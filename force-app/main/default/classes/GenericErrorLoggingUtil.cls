/**
 * Centralised error logging for Apex classes, triggers, async jobs and Flows.
 *
 * Errors are published as Error_Log_Event__e (Publish Immediately) and persisted to Error_Log__c
 * by ErrorLogEventTrigger in a separate transaction, so a log survives a rollback of the
 * transaction that raised the error.
 *
 * Logging never throws. If publishing or persisting fails, details go to the debug log only and
 * are never re-logged, so the caller's original exception is not hidden.
 *
 * without sharing: logging must work for every user regardless of their access to Error_Log__c.
 */
public without sharing class GenericErrorLoggingUtil {

    public static final String OPERATION_INSERT = 'Insert';
    public static final String OPERATION_UPDATE = 'Update';
    public static final String OPERATION_DELETE = 'Delete';
    public static final String OPERATION_UNDELETE = 'Undelete';
    public static final String OPERATION_UPSERT = 'Upsert';

    private static final Integer TEXT_LENGTH = 255;
    private static final Integer OPERATION_LENGTH = 40;
    private static final Integer ID_LENGTH = 18;
    private static final Integer REQUEST_ID_LENGTH = 100;
    private static final Integer LONG_TEXT_LENGTH = 32768;
    private static final String NO_DESCRIPTION = 'No error description provided.';

    private static Boolean isLogging = false;

    @TestVisible
    private static Boolean simulatePublishFailure = false;
    @TestVisible
    private static Boolean simulatePersistFailure = false;

    public class LoggingException extends Exception {}

    public class LogEntry {
        public String errorCode;
        public String errorDescription;
        public String className;
        public String methodName;
        public String flowName;
        public String operationType;
        public String recordId;
        public String stackTrace;
        public Datetime logDateTime = Datetime.now();
    }

    public class FlowLogRequest {
        @InvocableVariable(label='Flow Name' required=true)
        public String flowName;

        @InvocableVariable(label='Error Message' description='Usually {!$Flow.FaultMessage}' required=true)
        public String errorMessage;

        @InvocableVariable(label='Error Code')
        public String errorCode;

        @InvocableVariable(label='Element Name' description='Flow element that failed. Stored in Method Name.')
        public String elementName;

        @InvocableVariable(label='Operation Type' description='For example Insert, Update, Delete, Upsert')
        public String operationType;

        @InvocableVariable(label='Record Id')
        public String recordId;
    }

    // ---------------------------------------------------------------- Exceptions

    public static void logException(Exception ex) {
        logException(ex, null, null, null, null);
    }

    public static void logException(Exception ex, String className, String methodName) {
        logException(ex, className, methodName, null, null);
    }

    public static void logException(Exception ex, String className, String methodName, String operationType) {
        logException(ex, className, methodName, operationType, null);
    }

    public static void logException(
        Exception ex, String className, String methodName, String operationType, Id recordId
    ) {
        if (ex == null) {
            return;
        }
        try {
            log(buildExceptionEntries(ex, className, methodName, operationType, recordId));
        } catch (Exception loggingEx) {
            debugFailure('Unable to build exception log', loggingEx);
        }
    }

    // ---------------------------------------------------------------- DML results

    public static Integer logSaveResults(
        List<Database.SaveResult> results, String className, String methodName, String operationType
    ) {
        return logSaveResults(results, null, className, methodName, operationType);
    }

    /**
     * Pass the records list used for the DML so failed inserts, which have no Id in their
     * SaveResult, can still be matched to a record by position. Returns the number of failed rows.
     */
    public static Integer logSaveResults(
        List<Database.SaveResult> results, List<SObject> records,
        String className, String methodName, String operationType
    ) {
        List<DmlOutcome> outcomes = new List<DmlOutcome>();
        if (results != null) {
            for (Database.SaveResult result : results) {
                outcomes.add(new DmlOutcome(result.isSuccess(), result.getId(), result.getErrors()));
            }
        }
        return logOutcomes(outcomes, records, className, methodName, operationType);
    }

    public static Integer logUpsertResults(
        List<Database.UpsertResult> results, String className, String methodName
    ) {
        return logUpsertResults(results, null, className, methodName);
    }

    public static Integer logUpsertResults(
        List<Database.UpsertResult> results, List<SObject> records, String className, String methodName
    ) {
        List<DmlOutcome> outcomes = new List<DmlOutcome>();
        if (results != null) {
            for (Database.UpsertResult result : results) {
                outcomes.add(new DmlOutcome(result.isSuccess(), result.getId(), result.getErrors()));
            }
        }
        return logOutcomes(outcomes, records, className, methodName, OPERATION_UPSERT);
    }

    public static Integer logDeleteResults(
        List<Database.DeleteResult> results, String className, String methodName
    ) {
        List<DmlOutcome> outcomes = new List<DmlOutcome>();
        if (results != null) {
            for (Database.DeleteResult result : results) {
                outcomes.add(new DmlOutcome(result.isSuccess(), result.getId(), result.getErrors()));
            }
        }
        return logOutcomes(outcomes, null, className, methodName, OPERATION_DELETE);
    }

    // ---------------------------------------------------------------- Manual errors

    public static void logError(String errorCode, String errorDescription, String className, String methodName) {
        logError(errorCode, errorDescription, className, methodName, null, null);
    }

    public static void logError(
        String errorCode, String errorDescription, String className, String methodName,
        String operationType, String recordId
    ) {
        LogEntry entry = new LogEntry();
        entry.errorCode = errorCode;
        entry.errorDescription = errorDescription;
        entry.className = className;
        entry.methodName = methodName;
        entry.operationType = operationType;
        entry.recordId = recordId;
        log(entry);
    }

    public static void log(LogEntry entry) {
        if (entry != null) {
            log(new List<LogEntry>{ entry });
        }
    }

    /**
     * Publishes all entries with a single EventBus.publish call. Prefer collecting entries and
     * calling this once over calling the single-entry methods inside a loop.
     */
    public static void log(List<LogEntry> entries) {
        if (entries == null || entries.isEmpty() || isLogging) {
            return;
        }
        isLogging = true;
        try {
            List<Error_Log_Event__e> events = new List<Error_Log_Event__e>();
            for (LogEntry entry : entries) {
                if (entry != null) {
                    events.add(toEvent(entry));
                }
            }
            if (events.isEmpty()) {
                return;
            }
            if (Limits.getPublishImmediateDML() >= Limits.getLimitPublishImmediateDML()) {
                debugEntries('Publish limit reached, error log not saved', entries);
                return;
            }
            if (simulatePublishFailure) {
                throw new LoggingException('Simulated publish failure');
            }
            List<Database.SaveResult> results = EventBus.publish(events);
            for (Integer i = 0; i < results.size(); i++) {
                if (!results[i].isSuccess()) {
                    System.debug(LoggingLevel.ERROR, 'Error log event not published: '
                        + results[i].getErrors() + ' | ' + events[i]);
                }
            }
        } catch (Exception loggingEx) {
            debugFailure('Unable to publish error log', loggingEx);
            debugEntries('Unsaved error log', entries);
        } finally {
            isLogging = false;
        }
    }

    // ---------------------------------------------------------------- Flow

    @InvocableMethod(
        label='Log Error'
        description='Writes an Error Log record. Call from a Fault path with {!$Flow.FaultMessage}.'
        category='Error Logging'
    )
    public static void logFromFlow(List<FlowLogRequest> requests) {
        if (requests == null) {
            return;
        }
        List<LogEntry> entries = new List<LogEntry>();
        for (FlowLogRequest request : requests) {
            if (request == null) {
                continue;
            }
            LogEntry entry = new LogEntry();
            entry.flowName = request.flowName;
            entry.errorDescription = request.errorMessage;
            entry.errorCode = String.isBlank(request.errorCode) ? 'FLOW_ERROR' : request.errorCode;
            entry.methodName = request.elementName;
            entry.operationType = request.operationType;
            entry.recordId = request.recordId;
            entries.add(entry);
        }
        log(entries);
    }

    // ---------------------------------------------------------------- Subscriber

    /**
     * Called only by ErrorLogEventTrigger. Must never call log(): a failure here would
     * otherwise publish another event and loop.
     */
    public static void persistEvents(List<Error_Log_Event__e> events) {
        if (events == null || events.isEmpty()) {
            return;
        }
        try {
            if (simulatePersistFailure) {
                throw new LoggingException('Simulated persist failure');
            }
            List<Error_Log__c> logs = new List<Error_Log__c>();
            for (Error_Log_Event__e event : events) {
                logs.add(new Error_Log__c(
                    Error_Code__c = event.Error_Code__c,
                    Error_Description__c = event.Error_Description__c,
                    Class_Name__c = event.Class_Name__c,
                    Method_Name__c = event.Method_Name__c,
                    Flow_Name__c = event.Flow_Name__c,
                    Operation_Type__c = event.Operation_Type__c,
                    Record_Id__c = event.Record_Id__c,
                    Stack_Trace__c = event.Stack_Trace__c,
                    Log_Date_Time__c = event.Log_Date_Time__c,
                    Request_Id__c = event.Request_Id__c,
                    Running_User__c = toUserId(event.Running_User_Id__c)
                ));
            }
            List<Database.SaveResult> results = Database.insert(logs, false);
            for (Integer i = 0; i < results.size(); i++) {
                if (!results[i].isSuccess()) {
                    System.debug(LoggingLevel.ERROR, 'Error log not saved: '
                        + results[i].getErrors() + ' | ' + logs[i]);
                }
            }
        } catch (Exception persistEx) {
            debugFailure('Unable to persist error log events', persistEx);
        }
    }

    // ---------------------------------------------------------------- Internals

    private class DmlOutcome {
        Boolean isSuccess;
        Id recordId;
        List<Database.Error> errors;

        DmlOutcome(Boolean isSuccess, Id recordId, List<Database.Error> errors) {
            this.isSuccess = isSuccess;
            this.recordId = recordId;
            this.errors = errors;
        }
    }

    private static Integer logOutcomes(
        List<DmlOutcome> outcomes, List<SObject> records,
        String className, String methodName, String operationType
    ) {
        Integer failedRows = 0;
        try {
            List<LogEntry> entries = new List<LogEntry>();
            Boolean recordsAligned = records != null && records.size() == outcomes.size();
            for (Integer i = 0; i < outcomes.size(); i++) {
                DmlOutcome outcome = outcomes[i];
                if (outcome.isSuccess) {
                    continue;
                }
                failedRows++;
                Id recordId = outcome.recordId;
                if (recordId == null && recordsAligned && records[i] != null) {
                    recordId = records[i].Id;
                }
                List<Database.Error> errors = outcome.errors == null
                    ? new List<Database.Error>() : outcome.errors;
                if (errors.isEmpty()) {
                    entries.add(newDmlEntry(null, NO_DESCRIPTION, recordId, className, methodName, operationType));
                }
                for (Database.Error error : errors) {
                    String description = error.getMessage();
                    if (error.getFields() != null && !error.getFields().isEmpty()) {
                        description += ' [Fields: ' + String.join(error.getFields(), ', ') + ']';
                    }
                    String code = error.getStatusCode() == null ? null : error.getStatusCode().name();
                    entries.add(newDmlEntry(code, description, recordId, className, methodName, operationType));
                }
            }
            log(entries);
        } catch (Exception loggingEx) {
            debugFailure('Unable to build DML result log', loggingEx);
        }
        return failedRows;
    }

    private static LogEntry newDmlEntry(
        String code, String description, Id recordId,
        String className, String methodName, String operationType
    ) {
        LogEntry entry = new LogEntry();
        entry.errorCode = code;
        entry.errorDescription = description;
        entry.recordId = recordId;
        entry.className = className;
        entry.methodName = methodName;
        entry.operationType = operationType;
        return entry;
    }

    private static List<LogEntry> buildExceptionEntries(
        Exception ex, String className, String methodName, String operationType, Id recordId
    ) {
        String stackTrace = ex.getStackTraceString();
        String[] origin = parseOrigin(stackTrace);
        String resolvedClass = String.isBlank(className) ? origin[0] : className;
        String resolvedMethod = String.isBlank(methodName) ? origin[1] : methodName;
        String causeText = ex.getCause() == null
            ? '' : '\nCaused by: ' + ex.getCause().getTypeName() + ': ' + ex.getCause().getMessage();

        List<LogEntry> entries = new List<LogEntry>();
        if (ex instanceof DmlException && ex.getNumDml() > 0) {
            for (Integer i = 0; i < ex.getNumDml(); i++) {
                LogEntry entry = new LogEntry();
                entry.errorCode = ex.getDmlType(i) == null ? ex.getTypeName() : ex.getDmlType(i).name();
                entry.errorDescription = ex.getDmlMessage(i);
                List<String> fieldNames = ex.getDmlFieldNames(i);
                if (fieldNames != null && !fieldNames.isEmpty()) {
                    entry.errorDescription += ' [Fields: ' + String.join(fieldNames, ', ') + ']';
                }
                entry.recordId = ex.getDmlId(i) == null ? recordId : ex.getDmlId(i);
                entry.className = resolvedClass;
                entry.methodName = resolvedMethod;
                entry.operationType = operationType;
                entry.stackTrace = stackTrace;
                entries.add(entry);
            }
            return entries;
        }

        LogEntry entry = new LogEntry();
        entry.errorCode = ex.getTypeName();
        entry.errorDescription = ex.getMessage() + causeText;
        entry.className = resolvedClass;
        entry.methodName = resolvedMethod;
        entry.operationType = operationType;
        entry.recordId = recordId;
        entry.stackTrace = stackTrace;
        entries.add(entry);
        return entries;
    }

    /**
     * Reads class and method from the top stack frame, for example
     * "Class.AccountService.syncAccounts: line 12, column 1" or "Trigger.AccountTrigger: line 3".
     */
    @TestVisible
    private static String[] parseOrigin(String stackTrace) {
        String[] origin = new String[]{ null, null };
        if (String.isBlank(stackTrace) || stackTrace == '()') {
            return origin;
        }
        String frame = stackTrace.split('\n')[0].substringBefore(':');
        List<String> parts = frame.split('\\.');
        if (parts.size() >= 3 && parts[0] == 'Class') {
            parts.remove(0);
            origin[1] = parts.remove(parts.size() - 1);
            origin[0] = String.join(parts, '.');
        } else if (parts.size() == 2 && parts[0] == 'Trigger') {
            origin[0] = parts[1];
        } else {
            origin[0] = frame;
        }
        return origin;
    }

    private static Error_Log_Event__e toEvent(LogEntry entry) {
        return new Error_Log_Event__e(
            Error_Code__c = truncate(entry.errorCode, TEXT_LENGTH),
            Error_Description__c = truncate(
                String.isBlank(entry.errorDescription) ? NO_DESCRIPTION : entry.errorDescription, LONG_TEXT_LENGTH),
            Class_Name__c = truncate(entry.className, TEXT_LENGTH),
            Method_Name__c = truncate(entry.methodName, TEXT_LENGTH),
            Flow_Name__c = truncate(entry.flowName, TEXT_LENGTH),
            Operation_Type__c = truncate(entry.operationType, OPERATION_LENGTH),
            Record_Id__c = truncate(entry.recordId, ID_LENGTH),
            Stack_Trace__c = truncate(entry.stackTrace, LONG_TEXT_LENGTH),
            Log_Date_Time__c = entry.logDateTime == null ? Datetime.now() : entry.logDateTime,
            Running_User_Id__c = UserInfo.getUserId(),
            Request_Id__c = truncate(Request.getCurrent().getRequestId(), REQUEST_ID_LENGTH)
        );
    }

    private static Id toUserId(String value) {
        if (String.isBlank(value) || !value.startsWith('005')) {
            return null;
        }
        try {
            return Id.valueOf(value);
        } catch (Exception ex) {
            return null;
        }
    }

    private static String truncate(String value, Integer maxLength) {
        return value == null ? null : value.left(maxLength);
    }

    private static void debugFailure(String context, Exception ex) {
        System.debug(LoggingLevel.ERROR, context + ': ' + ex.getTypeName() + ': ' + ex.getMessage()
            + '\n' + ex.getStackTraceString());
    }

    private static void debugEntries(String context, List<LogEntry> entries) {
        for (LogEntry entry : entries) {
            if (entry != null) {
                System.debug(LoggingLevel.ERROR, context + ': ' + JSON.serialize(entry));
            }
        }
    }
}