@IsTest
private class GenericDmlServiceTest {

    private static final String CLASS_NAME = 'GenericDmlServiceTest';

    private static GenericDmlService.Options options(String methodName) {
        return new GenericDmlService.Options(CLASS_NAME, methodName);
    }

    private static String uniqueEmail(String label) {
        return 'generic.dml.' + label + '.' + String.valueOf(Crypto.getRandomInteger()).replace('-', '')
            + '@example.com';
    }

    private static Boolean hasErrorCode(List<Error_Log__c> logs, String errorCode) {
        for (Error_Log__c log : logs) {
            if (log.Error_Code__c == errorCode) {
                return true;
            }
        }
        return false;
    }

    @IsTest
    static void insertsUpdatesAndUpsertsAnyObject() {
        GenericDmlService.Options insertOptions = options('insertsUpdatesAndUpsertsAnyObject');
        insertOptions.dmlOptions = new Database.DMLOptions();

        Test.startTest();
        List<Database.SaveResult> inserted = GenericDmlService.insertRecords(
            'Account',
            new List<Map<String, Object>>{
                new Map<String, Object>{ 'Name' => 'Generic Dml One', 'Description' => 'Generic DML test' },
                new Map<String, Object>{ 'Name' => 'Generic Dml Two', 'Description' => 'Generic DML test' }
            },
            insertOptions
        );
        Assert.isTrue(inserted[0].isSuccess(), String.valueOf(inserted[0].getErrors()));
        Assert.isTrue(inserted[1].isSuccess(), String.valueOf(inserted[1].getErrors()));
        Id firstId = inserted[0].getId();
        List<Database.SaveResult> updated = GenericDmlService.updateRecords(
            'Account',
            new List<Map<String, Object>>{
                new Map<String, Object>{ 'Id' => firstId, 'Name' => 'Generic Dml One Updated' }
            }
        );
        Account second = new Account(Id = inserted[1].getId(), Name = 'Generic Dml Two Updated');
        Account third = new Account(Name = 'Generic Dml Three', Description = 'Generic DML test');
        List<Database.UpsertResult> upserted = GenericDmlService.upsertRecords(
            new List<Account>{ second, third }, 'Id', options('insertsUpdatesAndUpsertsAnyObject')
        );
        Test.stopTest();

        Assert.areEqual(2, inserted.size());
        Assert.isTrue(inserted[0].isSuccess());
        Assert.isTrue(updated[0].isSuccess());
        Assert.isFalse(upserted[0].isCreated());
        Assert.isTrue(upserted[1].isCreated());
        Assert.areEqual(
            'Generic Dml One Updated',
            [SELECT Name FROM Account WHERE Id = :firstId].Name
        );
        Assert.areEqual(0, [SELECT COUNT() FROM Error_Log__c]);
    }

    @IsTest
    static void partialInsertKeepsSuccessAndLogsFailure() {
        GenericDmlService.Options insertOptions = options('partialInsertKeepsSuccessAndLogsFailure');
        List<Contact> contacts = new List<Contact>{
            new Contact(FirstName = 'Saved', LastName = 'Saved By Generic Dml', Email = uniqueEmail('saved')),
            new Contact(FirstName = 'Missing Last Name', Email = uniqueEmail('missing'))
        };

        Test.startTest();
        List<Database.SaveResult> results = GenericDmlService.insertRecords(contacts, insertOptions);
        Test.stopTest();

        Assert.isTrue(results[0].isSuccess(), String.valueOf(results[0].getErrors()));
        Assert.isFalse(results[1].isSuccess(), String.valueOf(results[1].getErrors()));
        Assert.areEqual(1, [SELECT COUNT() FROM Contact WHERE LastName = 'Saved By Generic Dml']);

        List<Error_Log__c> logs = [
            SELECT Error_Code__c, Class_Name__c, Method_Name__c, Operation_Type__c, Error_Description__c
            FROM Error_Log__c
        ];
        Assert.areEqual(1, logs.size());
        Assert.areEqual('REQUIRED_FIELD_MISSING', logs[0].Error_Code__c);
        Assert.areEqual(CLASS_NAME, logs[0].Class_Name__c);
        Assert.areEqual('partialInsertKeepsSuccessAndLogsFailure', logs[0].Method_Name__c);
        Assert.areEqual('Insert', logs[0].Operation_Type__c);
        Assert.isTrue(logs[0].Error_Description__c.contains('LastName'));
    }

    @IsTest
    static void allOrNoneRollsBackAndLogs() {
        GenericDmlService.Options insertOptions = options('allOrNoneRollsBackAndLogs');
        insertOptions.allOrNone = true;
        Exception thrown;

        Test.startTest();
        try {
            GenericDmlService.insertRecords(
                new List<Contact>{
                    new Contact(FirstName = 'Rollback', LastName = 'Should Roll Back', Email = uniqueEmail('rollback')),
                    new Contact(FirstName = 'Missing Last Name', Email = uniqueEmail('rollback-missing'))
                },
                insertOptions
            );
        } catch (Exception ex) {
            thrown = ex;
        }
        Test.stopTest();

        Assert.isNotNull(thrown);
        Assert.areEqual(0, [SELECT COUNT() FROM Contact WHERE LastName = 'Should Roll Back']);
        List<Error_Log__c> logs = [
            SELECT Error_Code__c, Operation_Type__c, Class_Name__c FROM Error_Log__c
        ];
        Assert.isFalse(logs.isEmpty());
        Assert.areEqual('Insert', logs[0].Operation_Type__c);
        Assert.areEqual(CLASS_NAME, logs[0].Class_Name__c);
        Assert.isTrue(hasErrorCode(logs, 'REQUIRED_FIELD_MISSING'));
    }

    @IsTest
    static void deletesAndRestoresById() {
        Account account = new Account(Name = 'Generic Dml Delete', Description = 'Generic DML test');
        insert account;

        GenericDmlService.Options logged = options('deletesAndRestoresById');

        Test.startTest();
        List<Database.DeleteResult> deleted = GenericDmlService.deleteByIds(new List<Id>{ account.Id });
        List<Database.UndeleteResult> restored = GenericDmlService.undeleteRecords(
            new List<Account>{ new Account(Id = account.Id) }
        );
        List<Database.UndeleteResult> undeleteWhileLive = GenericDmlService.undeleteByIds(
            new List<Id>{ account.Id }, logged
        );
        List<Database.DeleteResult> deletedAgain = GenericDmlService.deleteRecords(
            new List<Account>{ new Account(Id = account.Id) }, logged
        );
        List<Database.DeleteResult> deletedTwice = GenericDmlService.deleteByIds(
            new List<Id>{ account.Id }, logged
        );
        Test.stopTest();

        Assert.isTrue(deleted[0].isSuccess());
        Assert.isTrue(restored[0].isSuccess());
        Assert.isFalse(undeleteWhileLive[0].isSuccess());
        Assert.isTrue(deletedAgain[0].isSuccess());
        Assert.isFalse(deletedTwice[0].isSuccess());
        List<Account> deletedAccounts = [
            SELECT IsDeleted FROM Account WHERE Id = :account.Id ALL ROWS
        ];
        Assert.areEqual(1, deletedAccounts.size());
        Assert.isTrue(deletedAccounts[0].IsDeleted);

        Set<String> operations = new Set<String>();
        for (Error_Log__c log : [SELECT Operation_Type__c FROM Error_Log__c]) {
            operations.add(log.Operation_Type__c);
        }
        Assert.isTrue(operations.contains('Undelete'), String.valueOf(operations));
        Assert.isTrue(operations.contains('Delete'), String.valueOf(operations));
    }

    @IsTest
    static void buildsFieldValuesForAnyObject() {
        SObject contact = GenericDmlService.newRecord('Contact', new Map<String, Object>{
            'LastName' => 'Coerced',
            'Phone' => '',
            'DoNotCall' => 'true',
            'Birthdate' => '2020-01-15',
            'Email' => null
        });
        SObject account = GenericDmlService.newRecord('Account', new Map<String, Object>{
            'Name' => 'Coerced',
            'NumberOfEmployees' => 25,
            'AnnualRevenue' => '1000.50'
        });
        SObject eventRecord = GenericDmlService.newRecord('Event', new Map<String, Object>{
            'StartDateTime' => '2026-11-10T10:30:00.000Z',
            'EndDateTime' => '2026-11-10 11:30:00'
        });

        Assert.areEqual('Coerced', contact.get('LastName'));
        Assert.areEqual('', contact.get('Phone'));
        Assert.areEqual(true, contact.get('DoNotCall'));
        Assert.areEqual(Date.newInstance(2020, 1, 15), contact.get('Birthdate'));
        Assert.areEqual(null, contact.get('Email'));
        Assert.areEqual(25, account.get('NumberOfEmployees'));
        Assert.areEqual(1000.50, account.get('AnnualRevenue'));
        Assert.areEqual(
            Datetime.newInstanceGmt(2026, 11, 10, 10, 30, 0),
            eventRecord.get('StartDateTime')
        );
        Assert.areEqual(Datetime.valueOf('2026-11-10 11:30:00'), eventRecord.get('EndDateTime'));
    }

    @IsTest
    static void rejectsInvalidInputBeforeDml() {
        List<SObject> noRecords = null;
        Assert.areEqual(0, GenericDmlService.insertRecords(noRecords).size());
        Assert.areEqual(0, GenericDmlService.updateRecords(new List<Account>()).size());
        Assert.areEqual(0, GenericDmlService.deleteByIds(new List<Id>()).size());
        Assert.areEqual(0, GenericDmlService.newRecords('Account', new List<Map<String, Object>>()).size());

        assertException(delegateInsertNull(), 'null');
        assertException(delegateMixedTypes(), 'same object type');
        assertException(delegateNullId(), 'null');
        assertException(delegateMixedIds(), 'same object type');
        assertException(delegateUnknownObject(), 'Not_A_Real_Object__c');
        assertException(delegateUnknownField(), 'NotAField__c');
        assertException(delegateBadDate(), 'Birthdate');
        assertException(delegateUpdateWithoutId(), 'Id');
        assertException(delegateNonExternalId(), 'Name');
        assertException(delegateBlankObject(), 'Object API name is required');
    }

    @IsTest
    static void systemModeInsertSavesTheRecord() {
        GenericDmlService.Options insertOptions = options('systemModeInsertSavesTheRecord');
        insertOptions.enforceUserMode = false;

        Test.startTest();
        List<Database.SaveResult> results = GenericDmlService.insertRecords(
            new List<Account>{ new Account(Name = 'Generic Dml System Mode', Description = 'Generic DML test') },
            insertOptions
        );
        Test.stopTest();

        Assert.isTrue(results[0].isSuccess(), String.valueOf(results[0].getErrors()));
        Assert.areEqual(1, [SELECT COUNT() FROM Account WHERE Name = 'Generic Dml System Mode']);
    }

    private static String delegateInsertNull() {
        try {
            GenericDmlService.insertRecords(new List<Account>{ null });
            return null;
        } catch (Exception ex) {
            return ex.getMessage();
        }
    }

    private static String delegateMixedTypes() {
        try {
            GenericDmlService.insertRecords(new List<SObject>{
                new Account(Name = 'Mixed'),
                new Contact(LastName = 'Mixed')
            });
            return null;
        } catch (Exception ex) {
            return ex.getMessage();
        }
    }

    private static String delegateUnknownObject() {
        try {
            GenericDmlService.newRecord('Not_A_Real_Object__c', new Map<String, Object>{ 'Name' => 'x' });
            return null;
        } catch (Exception ex) {
            return ex.getMessage();
        }
    }

    private static String delegateUnknownField() {
        try {
            GenericDmlService.newRecord('Account', new Map<String, Object>{ 'NotAField__c' => 'x' });
            return null;
        } catch (Exception ex) {
            return ex.getMessage();
        }
    }

    private static String delegateBadDate() {
        try {
            GenericDmlService.newRecord('Contact', new Map<String, Object>{ 'Birthdate' => 'not-a-date' });
            return null;
        } catch (Exception ex) {
            return ex.getMessage();
        }
    }

    private static String delegateUpdateWithoutId() {
        try {
            GenericDmlService.updateRecords('Account', new List<Map<String, Object>>{
                new Map<String, Object>{ 'Name' => 'No Id' }
            });
            return null;
        } catch (Exception ex) {
            return ex.getMessage();
        }
    }

    private static String delegateNonExternalId() {
        try {
            GenericDmlService.upsertRecords(
                new List<Account>{ new Account(Name = 'No External Id') }, 'Name', null
            );
            return null;
        } catch (Exception ex) {
            return ex.getMessage();
        }
    }

    private static String delegateNullId() {
        try {
            GenericDmlService.deleteByIds(new List<Id>{ null });
            return null;
        } catch (Exception ex) {
            return ex.getMessage();
        }
    }

    private static String delegateMixedIds() {
        try {
            GenericDmlService.undeleteByIds(new List<Id>{
                fakeId(Account.SObjectType),
                fakeId(Contact.SObjectType)
            });
            return null;
        } catch (Exception ex) {
            return ex.getMessage();
        }
    }

    private static Integer fakeIdCount = 1;

    private static Id fakeId(SObjectType objectType) {
        String prefix = objectType.getDescribe().getKeyPrefix();
        String body = String.valueOf(fakeIdCount++).leftPad(12, '0');
        return Id.valueOf(prefix + body);
    }

    private static String delegateBlankObject() {
        try {
            GenericDmlService.newRecords(' ', new List<Map<String, Object>>());
            return null;
        } catch (Exception ex) {
            return ex.getMessage();
        }
    }

    private static void assertException(String message, String expectedText) {
        Assert.isNotNull(message, 'Expected an exception containing ' + expectedText);
        Assert.isTrue(message.contains(expectedText), message);
    }
}