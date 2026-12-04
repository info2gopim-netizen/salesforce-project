@IsTest
private class GenericErrorLoggingUtilTest {

    private static final String CLASS_NAME = 'GenericErrorLoggingUtilTest';

    private static List<Error_Log__c> getLogs() {
        return [
            SELECT Error_Code__c, Error_Description__c, Class_Name__c, Method_Name__c, Flow_Name__c,
                   Operation_Type__c, Record_Id__c, Stack_Trace__c, Log_Date_Time__c,
                   Running_User__c, Request_Id__c
            FROM Error_Log__c
            ORDER BY Name
        ];
    }

    @IsTest
    static void logErrorStoresAllDetails() {
        Contact target = new Contact(FirstName = 'Log', LastName = 'Target');
        insert target;

        Test.startTest();
        GenericErrorLoggingUtil.logError(
            'CUSTOM_CODE', 'Something failed', 'AccountService', 'syncAccounts',
            GenericErrorLoggingUtil.OPERATION_UPDATE, target.Id
        );
        Test.stopTest();

        List<Error_Log__c> logs = getLogs();
        Assert.areEqual(1, logs.size());
        Error_Log__c log = logs[0];
        Assert.areEqual('CUSTOM_CODE', log.Error_Code__c);
        Assert.areEqual('Something failed', log.Error_Description__c);
        Assert.areEqual('AccountService', log.Class_Name__c);
        Assert.areEqual('syncAccounts', log.Method_Name__c);
        Assert.areEqual('Update', log.Operation_Type__c);
        Assert.areEqual(String.valueOf(target.Id), log.Record_Id__c);
        Assert.areEqual(UserInfo.getUserId(), log.Running_User__c);
        Assert.isNotNull(log.Log_Date_Time__c);
        Assert.isNotNull(log.Request_Id__c);
    }

    @IsTest
    static void saveResultValidationFailureIsLogged() {
        List<Contact> contacts = new List<Contact>{ new Contact(FirstName = 'No Last Name') };

        Test.startTest();
        List<Database.SaveResult> results = Database.insert(contacts, false);
        Integer failed = GenericErrorLoggingUtil.logSaveResults(
            results, contacts, CLASS_NAME, 'saveResultValidationFailureIsLogged',
            GenericErrorLoggingUtil.OPERATION_INSERT
        );
        Test.stopTest();

        Assert.areEqual(1, failed);
        List<Error_Log__c> logs = getLogs();
        Assert.areEqual(1, logs.size());
        Assert.areEqual('REQUIRED_FIELD_MISSING', logs[0].Error_Code__c);
        Assert.isTrue(logs[0].Error_Description__c.contains('LastName'));
        Assert.areEqual('Insert', logs[0].Operation_Type__c);
        Assert.areEqual(CLASS_NAME, logs[0].Class_Name__c);
    }

    @IsTest
    static void upsertAndDeleteResultFailuresAreLogged() {
        Contact deleted = new Contact(FirstName = 'Already', LastName = 'Deleted');
        insert deleted;
        delete deleted;

        Test.startTest();
        List<Contact> upserts = new List<Contact>{ new Contact(FirstName = 'Missing') };
        Integer upsertFailures = GenericErrorLoggingUtil.logUpsertResults(
            Database.upsert(upserts, false), upserts, CLASS_NAME, 'upsertContacts'
        );
        Integer deleteFailures = GenericErrorLoggingUtil.logDeleteResults(
            Database.delete(new List<Id>{ deleted.Id }, false), CLASS_NAME, 'deleteContacts'
        );
        Test.stopTest();

        Assert.areEqual(1, upsertFailures);
        Assert.areEqual(1, deleteFailures);
        Map<String, Error_Log__c> logsByOperation = new Map<String, Error_Log__c>();
        for (Error_Log__c log : getLogs()) {
            logsByOperation.put(log.Operation_Type__c, log);
        }
        Assert.areEqual('REQUIRED_FIELD_MISSING', logsByOperation.get('Upsert').Error_Code__c);
        Assert.areEqual(String.valueOf(deleted.Id), logsByOperation.get('Delete').Record_Id__c);
    }

    @IsTest
    static void bulkDmlFailuresUseSinglePublish() {
        List<Contact> contacts = new List<Contact>();
        for (Integer i = 0; i < 200; i++) {
            contacts.add(Math.mod(i, 2) == 0
                ? new Contact(FirstName = 'Valid', LastName = 'Contact ' + i)
                : new Contact(FirstName = 'Invalid ' + i));
        }

        Test.startTest();
        List<Database.SaveResult> results = Database.insert(contacts, false);
        Integer publishesBefore = Limits.getPublishImmediateDML();
        Integer failed = GenericErrorLoggingUtil.logSaveResults(
            results, contacts, CLASS_NAME, 'bulkInsert', GenericErrorLoggingUtil.OPERATION_INSERT
        );
        Integer publishCalls = Limits.getPublishImmediateDML() - publishesBefore;
        Test.stopTest();

        Assert.areEqual(100, failed);
        Assert.areEqual(1, publishCalls, 'All failures should be published in one call');
        Assert.areEqual(100, getLogs().size());
    }

    @IsTest
    static void exceptionIsLoggedWithStackTraceAndOrigin() {
        Test.startTest();
        try {
            Integer zero = 0;
            Integer result = 1 / zero;
        } catch (MathException ex) {
            GenericErrorLoggingUtil.logException(ex);
        }
        Test.stopTest();

        List<Error_Log__c> logs = getLogs();
        Assert.areEqual(1, logs.size());
        Assert.areEqual('System.MathException', logs[0].Error_Code__c);
        Assert.isTrue(String.isNotBlank(logs[0].Stack_Trace__c));
        Assert.areEqual(CLASS_NAME, logs[0].Class_Name__c);
        Assert.areEqual('exceptionIsLoggedWithStackTraceAndOrigin', logs[0].Method_Name__c);
    }

    @IsTest
    static void dmlExceptionLogsEachFailedRow() {
        List<Contact> contacts = new List<Contact>{
            new Contact(FirstName = 'A'), new Contact(FirstName = 'B')
        };

        Test.startTest();
        try {
            insert contacts;
            Assert.fail('Insert should have failed');
        } catch (DmlException ex) {
            GenericErrorLoggingUtil.logException(
                ex, 'ContactService', 'createContacts', GenericErrorLoggingUtil.OPERATION_INSERT
            );
        }
        Test.stopTest();

        List<Error_Log__c> logs = getLogs();
        Assert.areEqual(2, logs.size());
        for (Error_Log__c log : logs) {
            Assert.areEqual('REQUIRED_FIELD_MISSING', log.Error_Code__c);
            Assert.areEqual('ContactService', log.Class_Name__c);
            Assert.areEqual('createContacts', log.Method_Name__c);
        }
    }

    @IsTest
    static void exceptionCauseIsIncluded() {
        Test.startTest();
        GenericErrorLoggingUtil.logException(
            new GenericErrorLoggingUtil.LoggingException('Outer', new GenericErrorLoggingUtil.LoggingException('Inner')),
            CLASS_NAME, 'exceptionCauseIsIncluded'
        );
        Test.stopTest();

        Error_Log__c log = getLogs()[0];
        Assert.isTrue(log.Error_Description__c.contains('Outer'));
        Assert.isTrue(log.Error_Description__c.contains('Caused by'));
        Assert.isTrue(log.Error_Description__c.contains('Inner'));
    }

    @IsTest
    static void nullAndMissingParametersAreHandled() {
        Test.startTest();
        GenericErrorLoggingUtil.logException(null);
        GenericErrorLoggingUtil.log((GenericErrorLoggingUtil.LogEntry) null);
        GenericErrorLoggingUtil.log((List<GenericErrorLoggingUtil.LogEntry>) null);
        GenericErrorLoggingUtil.log(new List<GenericErrorLoggingUtil.LogEntry>{ null });
        GenericErrorLoggingUtil.logFromFlow(null);
        Integer saveFailures = GenericErrorLoggingUtil.logSaveResults(null, null, null, null);
        Integer upsertFailures = GenericErrorLoggingUtil.logUpsertResults(null, null, null);
        Integer deleteFailures = GenericErrorLoggingUtil.logDeleteResults(null, null, null);
        GenericErrorLoggingUtil.logError(null, null, null, null);
        Test.stopTest();

        Assert.areEqual(0, saveFailures);
        Assert.areEqual(0, upsertFailures);
        Assert.areEqual(0, deleteFailures);
        List<Error_Log__c> logs = getLogs();
        Assert.areEqual(1, logs.size(), 'Only the logError call has content to log');
        Assert.areEqual('No error description provided.', logs[0].Error_Description__c);
        Assert.isNull(logs[0].Class_Name__c);
        Assert.isNull(logs[0].Record_Id__c);
    }

    @IsTest
    static void longValuesAreTruncated() {
        GenericErrorLoggingUtil.LogEntry entry = new GenericErrorLoggingUtil.LogEntry();
        entry.className = 'C'.repeat(300);
        entry.errorDescription = 'D'.repeat(40000);
        entry.logDateTime = null;

        Test.startTest();
        GenericErrorLoggingUtil.log(entry);
        Test.stopTest();

        Error_Log__c log = getLogs()[0];
        Assert.areEqual(255, log.Class_Name__c.length());
        Assert.areEqual(32768, log.Error_Description__c.length());
        Assert.isNotNull(log.Log_Date_Time__c);
    }

    @IsTest
    static void flowInvocableLogsEachRequest() {
        GenericErrorLoggingUtil.FlowLogRequest withCode = new GenericErrorLoggingUtil.FlowLogRequest();
        withCode.flowName = 'Account_After_Save';
        withCode.errorMessage = 'Update Records failed';
        withCode.errorCode = 'FIELD_CUSTOM_VALIDATION_EXCEPTION';
        withCode.elementName = 'Update_Account';
        withCode.operationType = 'Update';

        GenericErrorLoggingUtil.FlowLogRequest minimal = new GenericErrorLoggingUtil.FlowLogRequest();
        minimal.flowName = 'Case_Screen_Flow';
        minimal.errorMessage = 'Fault';

        Test.startTest();
        GenericErrorLoggingUtil.logFromFlow(
            new List<GenericErrorLoggingUtil.FlowLogRequest>{ withCode, minimal, null }
        );
        Test.stopTest();

        Map<String, Error_Log__c> logsByFlow = new Map<String, Error_Log__c>();
        for (Error_Log__c log : getLogs()) {
            logsByFlow.put(log.Flow_Name__c, log);
        }
        Assert.areEqual(2, logsByFlow.size());
        Error_Log__c full = logsByFlow.get('Account_After_Save');
        Assert.areEqual('FIELD_CUSTOM_VALIDATION_EXCEPTION', full.Error_Code__c);
        Assert.areEqual('Update_Account', full.Method_Name__c);
        Assert.areEqual('Update', full.Operation_Type__c);
        Assert.areEqual('FLOW_ERROR', logsByFlow.get('Case_Screen_Flow').Error_Code__c);
    }

    @IsTest
    static void publishFailureDoesNotThrowOrHideOriginalException() {
        GenericErrorLoggingUtil.simulatePublishFailure = true;
        String caughtMessage;

        Test.startTest();
        try {
            try {
                throw new GenericErrorLoggingUtil.LoggingException('Original failure');
            } catch (Exception ex) {
                GenericErrorLoggingUtil.logException(ex, CLASS_NAME, 'publishFailure');
                throw ex;
            }
        } catch (Exception rethrown) {
            caughtMessage = rethrown.getMessage();
        }
        Test.stopTest();

        Assert.areEqual('Original failure', caughtMessage);
        Assert.areEqual(0, getLogs().size());
    }

    @IsTest
    static void persistFailureDoesNotThrowOrRecurse() {
        GenericErrorLoggingUtil.simulatePersistFailure = true;
        Error_Log_Event__e event = new Error_Log_Event__e(
            Error_Code__c = 'CODE',
            Error_Description__c = 'Will not be saved',
            Class_Name__c = CLASS_NAME,
            Method_Name__c = 'persistFailure'
        );

        Test.startTest();
        Integer publishesBefore = Limits.getPublishImmediateDML();
        GenericErrorLoggingUtil.persistEvents(new List<Error_Log_Event__e>{ event });
        Test.stopTest();

        Assert.areEqual(publishesBefore, Limits.getPublishImmediateDML(),
            'A persist failure must not publish another error log');
        Assert.areEqual(0, getLogs().size());
    }

    @IsTest
    static void logSurvivesRollbackOfCallingTransaction() {
        Test.startTest();
        Savepoint sp = Database.setSavepoint();
        insert new Contact(FirstName = 'Rolled', LastName = 'Back');
        GenericErrorLoggingUtil.logError('CODE', 'Logged before rollback', CLASS_NAME, 'rollback');
        Database.rollback(sp);
        Test.stopTest();

        Assert.areEqual(0, [SELECT COUNT() FROM Contact WHERE LastName = 'Back' AND FirstName = 'Rolled']);
        List<Error_Log__c> logs = getLogs();
        Assert.areEqual(1, logs.size(), 'Publish Immediately events must survive the rollback');
        Assert.areEqual('Logged before rollback', logs[0].Error_Description__c);
    }

    @IsTest
    static void parseOriginHandlesFrameFormats() {
        String[] classFrame = GenericErrorLoggingUtil.parseOrigin('Class.Outer.Inner.run: line 5, column 1');
        Assert.areEqual('Outer.Inner', classFrame[0]);
        Assert.areEqual('run', classFrame[1]);

        String[] triggerFrame = GenericErrorLoggingUtil.parseOrigin('Trigger.AccountTrigger: line 3, column 1');
        Assert.areEqual('AccountTrigger', triggerFrame[0]);
        Assert.isNull(triggerFrame[1]);

        String[] anonymous = GenericErrorLoggingUtil.parseOrigin('AnonymousBlock: line 1, column 1');
        Assert.areEqual('AnonymousBlock', anonymous[0]);

        String[] empty = GenericErrorLoggingUtil.parseOrigin('()');
        Assert.isNull(empty[0]);
        Assert.isNull(empty[1]);
    }
}