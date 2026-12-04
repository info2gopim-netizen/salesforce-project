/**
 * Bulk DML for any object the running user can access.
 *
 * Pass SObject records, or an object API name plus field maps. Each call performs one DML
 * statement. By default a failed row does not roll back the others, and every failure is
 * written through GenericErrorLoggingUtil. Set Options.allOrNone to roll the whole call back.
 *
 * User mode is enforced, so object and field permissions apply. Set Options.enforceUserMode
 * to false only for trusted platform code that must run in system mode.
 */
public with sharing class GenericDmlService {

    private static final String CLASS_NAME = 'GenericDmlService';

    public class GenericDmlException extends Exception {}

    public class Options {
        public Boolean allOrNone = false;
        public Boolean enforceUserMode = true;
        public String className;
        public String methodName;
        public Database.DMLOptions dmlOptions;

        public Options() {}

        public Options(String className, String methodName) {
            this.className = className;
            this.methodName = methodName;
        }
    }

    // ---------------------------------------------------------------- Insert

    public static List<Database.SaveResult> insertRecords(List<SObject> records) {
        return insertRecords(records, null);
    }

    public static List<Database.SaveResult> insertRecords(List<SObject> records, Options options) {
        return save(records, true, context(options, 'insertRecords'));
    }

    public static List<Database.SaveResult> insertRecords(String objectApiName, List<Map<String, Object>> rows) {
        return insertRecords(objectApiName, rows, null);
    }

    public static List<Database.SaveResult> insertRecords(
        String objectApiName, List<Map<String, Object>> rows, Options options
    ) {
        return insertRecords(newRecords(objectApiName, rows), options);
    }

    // ---------------------------------------------------------------- Update

    public static List<Database.SaveResult> updateRecords(List<SObject> records) {
        return updateRecords(records, null);
    }

    public static List<Database.SaveResult> updateRecords(List<SObject> records, Options options) {
        return save(records, false, context(options, 'updateRecords'));
    }

    public static List<Database.SaveResult> updateRecords(String objectApiName, List<Map<String, Object>> rows) {
        return updateRecords(objectApiName, rows, null);
    }

    public static List<Database.SaveResult> updateRecords(
        String objectApiName, List<Map<String, Object>> rows, Options options
    ) {
        List<SObject> records = newRecords(objectApiName, rows);
        for (SObject record : records) {
            if (record.Id == null) {
                throw new GenericDmlException('Update requires an Id for every ' + objectApiName + ' record.');
            }
        }
        return updateRecords(records, options);
    }

    // ---------------------------------------------------------------- Upsert

    public static List<Database.UpsertResult> upsertRecords(List<SObject> records) {
        return upsertRecords(records, null, null);
    }

    public static List<Database.UpsertResult> upsertRecords(List<SObject> records, Options options) {
        return upsertRecords(records, null, options);
    }

    public static List<Database.UpsertResult> upsertRecords(
        List<SObject> records, String externalIdField, Options options
    ) {
        Context ctx = context(options, 'upsertRecords');
        if (records == null || records.isEmpty()) {
            return new List<Database.UpsertResult>();
        }
        validateRecords(records);
        Schema.SObjectField externalId = externalIdToken(records[0].getSObjectType(), externalIdField);
        try {
            List<Database.UpsertResult> results = externalId == null
                ? Database.upsert(records, ctx.allOrNone, ctx.accessLevel)
                : Database.upsert(records, externalId, ctx.allOrNone, ctx.accessLevel);
            GenericErrorLoggingUtil.logUpsertResults(results, records, ctx.className, ctx.methodName);
            return results;
        } catch (Exception ex) {
            GenericErrorLoggingUtil.logException(
                ex, ctx.className, ctx.methodName, GenericErrorLoggingUtil.OPERATION_UPSERT
            );
            throw ex;
        }
    }

    public static List<Database.UpsertResult> upsertRecords(
        String objectApiName, List<Map<String, Object>> rows, String externalIdField, Options options
    ) {
        return upsertRecords(newRecords(objectApiName, rows), externalIdField, options);
    }

    // ---------------------------------------------------------------- Delete

    public static List<Database.DeleteResult> deleteRecords(List<SObject> records) {
        return deleteRecords(records, null);
    }

    public static List<Database.DeleteResult> deleteRecords(List<SObject> records, Options options) {
        Context ctx = context(options, 'deleteRecords');
        if (records == null || records.isEmpty()) {
            return new List<Database.DeleteResult>();
        }
        validateRecords(records);
        return remove(records, null, ctx);
    }

    public static List<Database.DeleteResult> deleteByIds(List<Id> recordIds) {
        return deleteByIds(recordIds, null);
    }

    public static List<Database.DeleteResult> deleteByIds(List<Id> recordIds, Options options) {
        Context ctx = context(options, 'deleteByIds');
        if (recordIds == null || recordIds.isEmpty()) {
            return new List<Database.DeleteResult>();
        }
        validateIds(recordIds);
        return remove(null, recordIds, ctx);
    }

    // ---------------------------------------------------------------- Undelete

    public static List<Database.UndeleteResult> undeleteRecords(List<SObject> records) {
        return undeleteRecords(records, null);
    }

    public static List<Database.UndeleteResult> undeleteRecords(List<SObject> records, Options options) {
        Context ctx = context(options, 'undeleteRecords');
        if (records == null || records.isEmpty()) {
            return new List<Database.UndeleteResult>();
        }
        validateRecords(records);
        return restore(records, null, ctx);
    }

    public static List<Database.UndeleteResult> undeleteByIds(List<Id> recordIds) {
        return undeleteByIds(recordIds, null);
    }

    public static List<Database.UndeleteResult> undeleteByIds(List<Id> recordIds, Options options) {
        Context ctx = context(options, 'undeleteByIds');
        if (recordIds == null || recordIds.isEmpty()) {
            return new List<Database.UndeleteResult>();
        }
        validateIds(recordIds);
        return restore(null, recordIds, ctx);
    }

    // ---------------------------------------------------------------- Build records

    public static SObject newRecord(String objectApiName, Map<String, Object> fields) {
        return newRecords(objectApiName, new List<Map<String, Object>>{ fields })[0];
    }

    public static List<SObject> newRecords(String objectApiName, List<Map<String, Object>> rows) {
        SObjectType objectType = resolveType(objectApiName);
        List<SObject> records = new List<SObject>();
        if (rows == null || rows.isEmpty()) {
            return records;
        }
        Map<String, Schema.SObjectField> fieldMap = objectType.getDescribe().fields.getMap();
        for (Map<String, Object> row : rows) {
            records.add(populate(objectType, fieldMap, row));
        }
        return records;
    }

    // ---------------------------------------------------------------- Internals

    private class Context {
        Boolean allOrNone;
        String className;
        String methodName;
        AccessLevel accessLevel;
        Database.DMLOptions dmlOptions;
    }

    private static Context context(Options options, String methodName) {
        Context ctx = new Context();
        ctx.allOrNone = options != null && options.allOrNone == true;
        ctx.className = options == null || String.isBlank(options.className) ? CLASS_NAME : options.className;
        ctx.methodName = options == null || String.isBlank(options.methodName) ? methodName : options.methodName;
        ctx.accessLevel = options != null && options.enforceUserMode == false
            ? AccessLevel.SYSTEM_MODE
            : AccessLevel.USER_MODE;
        ctx.dmlOptions = options == null ? null : options.dmlOptions;
        return ctx;
    }

    private static List<Database.SaveResult> save(List<SObject> records, Boolean isInsert, Context ctx) {
        if (records == null || records.isEmpty()) {
            return new List<Database.SaveResult>();
        }
        validateRecords(records);
        String operation = isInsert
            ? GenericErrorLoggingUtil.OPERATION_INSERT
            : GenericErrorLoggingUtil.OPERATION_UPDATE;
        try {
            List<Database.SaveResult> results = dmlSave(records, isInsert, ctx);
            GenericErrorLoggingUtil.logSaveResults(results, records, ctx.className, ctx.methodName, operation);
            return results;
        } catch (Exception ex) {
            GenericErrorLoggingUtil.logException(ex, ctx.className, ctx.methodName, operation);
            throw ex;
        }
    }

    private static List<Database.SaveResult> dmlSave(List<SObject> records, Boolean isInsert, Context ctx) {
        if (ctx.dmlOptions == null) {
            return isInsert
                ? Database.insert(records, ctx.allOrNone, ctx.accessLevel)
                : Database.update(records, ctx.allOrNone, ctx.accessLevel);
        }
        Database.DMLOptions dmlOptions = (Database.DMLOptions) ctx.dmlOptions.clone();
        dmlOptions.optAllOrNone = ctx.allOrNone;
        return isInsert
            ? Database.insert(records, dmlOptions, ctx.accessLevel)
            : Database.update(records, dmlOptions, ctx.accessLevel);
    }

    private static List<Database.DeleteResult> remove(List<SObject> records, List<Id> recordIds, Context ctx) {
        try {
            List<Database.DeleteResult> results = records == null
                ? Database.delete(recordIds, ctx.allOrNone, ctx.accessLevel)
                : Database.delete(records, ctx.allOrNone, ctx.accessLevel);
            GenericErrorLoggingUtil.logDeleteResults(results, ctx.className, ctx.methodName);
            return results;
        } catch (Exception ex) {
            GenericErrorLoggingUtil.logException(
                ex, ctx.className, ctx.methodName, GenericErrorLoggingUtil.OPERATION_DELETE
            );
            throw ex;
        }
    }

    private static List<Database.UndeleteResult> restore(List<SObject> records, List<Id> recordIds, Context ctx) {
        try {
            List<Database.UndeleteResult> results = records == null
                ? Database.undelete(recordIds, ctx.allOrNone, ctx.accessLevel)
                : Database.undelete(records, ctx.allOrNone, ctx.accessLevel);
            logUndeleteResults(results, ctx.className, ctx.methodName);
            return results;
        } catch (Exception ex) {
            GenericErrorLoggingUtil.logException(
                ex, ctx.className, ctx.methodName, GenericErrorLoggingUtil.OPERATION_UNDELETE
            );
            throw ex;
        }
    }

    private static void logUndeleteResults(
        List<Database.UndeleteResult> results, String className, String methodName
    ) {
        List<GenericErrorLoggingUtil.LogEntry> entries = new List<GenericErrorLoggingUtil.LogEntry>();
        if (results != null) {
            for (Database.UndeleteResult result : results) {
                if (result.isSuccess()) {
                    continue;
                }
                List<Database.Error> errors = result.getErrors();
                if (errors == null || errors.isEmpty()) {
                    entries.add(undeleteEntry(null, 'Undelete failed.', result.getId(), className, methodName));
                    continue;
                }
                for (Database.Error error : errors) {
                    String description = error.getMessage();
                    if (error.getFields() != null && !error.getFields().isEmpty()) {
                        description += ' [Fields: ' + String.join(error.getFields(), ', ') + ']';
                    }
                    String code = error.getStatusCode() == null ? null : error.getStatusCode().name();
                    entries.add(undeleteEntry(code, description, result.getId(), className, methodName));
                }
            }
        }
        GenericErrorLoggingUtil.log(entries);
    }

    private static GenericErrorLoggingUtil.LogEntry undeleteEntry(
        String code, String description, Id recordId, String className, String methodName
    ) {
        GenericErrorLoggingUtil.LogEntry entry = new GenericErrorLoggingUtil.LogEntry();
        entry.errorCode = code;
        entry.errorDescription = description;
        entry.recordId = recordId;
        entry.className = className;
        entry.methodName = methodName;
        entry.operationType = GenericErrorLoggingUtil.OPERATION_UNDELETE;
        return entry;
    }

    private static void validateRecords(List<SObject> records) {
        SObjectType expected;
        for (SObject record : records) {
            if (record == null) {
                throw new GenericDmlException('Record list contains a null entry.');
            }
            if (expected == null) {
                expected = record.getSObjectType();
            } else if (record.getSObjectType() != expected) {
                throw new GenericDmlException(
                    'All records in one DML call must be the same object type. Found '
                    + expected.getDescribe().getName() + ' and ' + record.getSObjectType().getDescribe().getName() + '.'
                );
            }
        }
    }

    private static void validateIds(List<Id> recordIds) {
        SObjectType expected;
        for (Id recordId : recordIds) {
            if (recordId == null) {
                throw new GenericDmlException('Id list contains a null entry.');
            }
            if (expected == null) {
                expected = recordId.getSObjectType();
            } else if (recordId.getSObjectType() != expected) {
                throw new GenericDmlException('All ids in one DML call must be the same object type.');
            }
        }
    }

    private static Schema.SObjectField externalIdToken(SObjectType objectType, String fieldName) {
        if (String.isBlank(fieldName)) {
            return null;
        }
        Schema.SObjectField field = objectType.getDescribe().fields.getMap().get(fieldName);
        if (field == null) {
            throw new GenericDmlException(
                'Field ' + fieldName + ' does not exist on ' + objectType.getDescribe().getName() + '.'
            );
        }
        Schema.DescribeFieldResult describe = field.getDescribe();
        if (!describe.isExternalId() && !describe.isIdLookup()) {
            throw new GenericDmlException(
                fieldName + ' cannot be used for upsert. Use the Id or an external id field.'
            );
        }
        return field;
    }

    private static SObjectType resolveType(String objectApiName) {
        if (String.isBlank(objectApiName)) {
            throw new GenericDmlException('Object API name is required.');
        }
        try {
            return Schema.describeSObjects(new List<String>{ objectApiName })[0].getSObjectType();
        } catch (Exception ex) {
            throw new GenericDmlException('Unable to resolve object ' + objectApiName + ': ' + ex.getMessage());
        }
    }

    private static SObject populate(
        SObjectType objectType, Map<String, Schema.SObjectField> fieldMap, Map<String, Object> values
    ) {
        SObject record = objectType.newSObject();
        if (values == null || values.isEmpty()) {
            return record;
        }
        String objectName = objectType.getDescribe().getName();
        for (String fieldName : values.keySet()) {
            Schema.SObjectField field = fieldMap.get(fieldName);
            if (field == null) {
                throw new GenericDmlException('Field ' + fieldName + ' does not exist on ' + objectName + '.');
            }
            try {
                record.put(field, coerce(values.get(fieldName), field.getDescribe()));
            } catch (GenericDmlException ex) {
                throw ex;
            } catch (Exception ex) {
                throw new GenericDmlException(
                    'Cannot set ' + objectName + '.' + fieldName + ' to "' + values.get(fieldName) + '". '
                    + ex.getMessage()
                );
            }
        }
        return record;
    }

    private static Object coerce(Object value, Schema.DescribeFieldResult describe) {
        if (value == null || !(value instanceof String)) {
            return value;
        }
        String text = (String) value;
        Schema.DisplayType type = describe.getType();
        if (String.isBlank(text)) {
            return isTextType(type) ? text : null;
        }
        if (type == Schema.DisplayType.DATE) {
            return Date.valueOf(text.left(10));
        }
        if (type == Schema.DisplayType.DATETIME) {
            return text.contains('T')
                ? (Datetime) JSON.deserialize(JSON.serialize(text), Datetime.class)
                : Datetime.valueOf(text);
        }
        if (type == Schema.DisplayType.BOOLEAN) {
            return Boolean.valueOf(text);
        }
        if (type == Schema.DisplayType.INTEGER) {
            return Integer.valueOf(text);
        }
        if (type == Schema.DisplayType.DOUBLE
            || type == Schema.DisplayType.CURRENCY
            || type == Schema.DisplayType.PERCENT) {
            return Decimal.valueOf(text);
        }
        if (type == Schema.DisplayType.ID || type == Schema.DisplayType.REFERENCE) {
            return Id.valueOf(text);
        }
        return text;
    }

    private static Boolean isTextType(Schema.DisplayType type) {
        return type == Schema.DisplayType.STRING
            || type == Schema.DisplayType.TEXTAREA
            || type == Schema.DisplayType.PICKLIST
            || type == Schema.DisplayType.MULTIPICKLIST
            || type == Schema.DisplayType.EMAIL
            || type == Schema.DisplayType.PHONE
            || type == Schema.DisplayType.URL
            || type == Schema.DisplayType.COMBOBOX
            || type == Schema.DisplayType.ENCRYPTEDSTRING
            || type == Schema.DisplayType.BASE64;
    }
}