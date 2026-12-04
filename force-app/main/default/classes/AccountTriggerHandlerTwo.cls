public with sharing class AccountTriggerHandlerTwo {

    // Recursion guard for nested After Update executions.
    private static Set<Id> afterUpdateInProgress = new Set<Id>();

    // 1. BEFORE INSERT
    public static void handleBeforeInsert(List<Account> newAccounts) {
        System.debug(LoggingLevel.DEBUG, 'HANDLER: Before Insert Started');

        for (Account acc : newAccounts) {
            System.debug(LoggingLevel.DEBUG, 'Before Insert - Account Name: ' + acc.Name);

            if (String.isNotBlank(acc.Industry)) {
                acc.Description = 'Industry: ' + acc.Industry;
                System.debug(LoggingLevel.DEBUG, 'Description Assigned: ' + acc.Description);
            }
        }

        System.debug(LoggingLevel.DEBUG, 'HANDLER: Before Insert Completed');
    }

    // 2. AFTER INSERT
    public static void handleAfterInsert(List<Account> newAccounts) {
        System.debug(LoggingLevel.DEBUG, 'HANDLER: After Insert Started');

        for (Account acc : newAccounts) {
            System.debug(LoggingLevel.DEBUG, 'After Insert - Account Id: ' + acc.Id);
            System.debug(LoggingLevel.DEBUG, 'After Insert - Account Name: ' + acc.Name);
        }

        System.debug(LoggingLevel.DEBUG, 'HANDLER: After Insert Completed');
    }

    // 3. BEFORE UPDATE
    public static void handleBeforeUpdate(List<Account> newAccounts, Map<Id, Account> oldAccountMap) {
        System.debug(LoggingLevel.DEBUG, 'HANDLER: Before Update Started');

        for (Account acc : newAccounts) {
            Account oldAcc = oldAccountMap.get(acc.Id);

            System.debug(LoggingLevel.DEBUG, 'Before Update - Account Id: ' + acc.Id);
            System.debug(LoggingLevel.DEBUG, 'Old Industry: ' + oldAcc.Industry);
            System.debug(LoggingLevel.DEBUG, 'New Industry: ' + acc.Industry);

            if (acc.Industry != oldAcc.Industry) {
                acc.Description = 'Industry: ' + acc.Industry;
                System.debug(LoggingLevel.DEBUG, 'Industry Changed - Description Updated: ' + acc.Description);
            }
        }

        System.debug(LoggingLevel.DEBUG, 'HANDLER: Before Update Completed');
    }

    // 4. AFTER UPDATE WITH RECURSION HANDLING
    public static void handleAfterUpdate(List<Account> newAccounts, Map<Id, Account> oldAccountMap) {
        System.debug(LoggingLevel.DEBUG, 'HANDLER: After Update Started');

        List<Account> accountsToUpdate = new List<Account>();
        Set<Id> currentAccountIds = new Set<Id>();

        for (Account acc : newAccounts) {

            if (afterUpdateInProgress.contains(acc.Id)) {
                System.debug(LoggingLevel.DEBUG, 'RECURSION PREVENTED - Account Id: ' + acc.Id);
                continue;
            }

            Account oldAcc = oldAccountMap.get(acc.Id);

            System.debug(LoggingLevel.DEBUG, 'After Update - Account Id: ' + acc.Id);
            System.debug(LoggingLevel.DEBUG, 'Old Rating: ' + oldAcc.Rating);
            System.debug(LoggingLevel.DEBUG, 'New Rating: ' + acc.Rating);

            if (acc.Rating != oldAcc.Rating && acc.Rating == 'Hot' && acc.Description != 'Priority Account - Hot Rating') {
                accountsToUpdate.add(new Account(Id = acc.Id, Description = 'Priority Account - Hot Rating'));
                currentAccountIds.add(acc.Id);
                System.debug(LoggingLevel.DEBUG, 'Account Added For Update: ' + acc.Id);
            }
        }

        if (!accountsToUpdate.isEmpty()) {
            afterUpdateInProgress.addAll(currentAccountIds);

            try {
                System.debug(LoggingLevel.DEBUG, 'Updating Accounts - Count: ' + accountsToUpdate.size());
                update accountsToUpdate;
                System.debug(LoggingLevel.DEBUG, 'Account Update DML Completed');
            } finally {
                afterUpdateInProgress.removeAll(currentAccountIds);
                System.debug(LoggingLevel.DEBUG, 'Recursion Guard Cleared');
            }
        }

        System.debug(LoggingLevel.DEBUG, 'HANDLER: After Update Completed');
    }

    // 5. BEFORE DELETE
    public static void handleBeforeDelete(List<Account> oldAccounts) {
        System.debug(LoggingLevel.DEBUG, 'HANDLER: Before Delete Started');

        for (Account acc : oldAccounts) {
            System.debug(LoggingLevel.DEBUG, 'Before Delete - Account Id: ' + acc.Id);

            if (acc.Rating == 'Hot') {
                acc.addError('Hot Accounts cannot be deleted.');
                System.debug(LoggingLevel.DEBUG, 'Delete Blocked For Account: ' + acc.Id);
            }
        }

        System.debug(LoggingLevel.DEBUG, 'HANDLER: Before Delete Completed');
    }

    // 6. AFTER DELETE
    public static void handleAfterDelete(List<Account> oldAccounts) {
        System.debug(LoggingLevel.DEBUG, 'HANDLER: After Delete Started');

        for (Account acc : oldAccounts) {
            System.debug(LoggingLevel.DEBUG, 'Deleted Account Id: ' + acc.Id);
            System.debug(LoggingLevel.DEBUG, 'Deleted Account Name: ' + acc.Name);
        }

        System.debug(LoggingLevel.DEBUG, 'HANDLER: After Delete Completed');
    }

    // 7. AFTER UNDELETE
    public static void handleAfterUndelete(List<Account> newAccounts) {
        System.debug(LoggingLevel.DEBUG, 'HANDLER: After Undelete Started');

        for (Account acc : newAccounts) {
            System.debug(LoggingLevel.DEBUG, 'Restored Account Id: ' + acc.Id);
            System.debug(LoggingLevel.DEBUG, 'Restored Account Name: ' + acc.Name);
        }

        System.debug(LoggingLevel.DEBUG, 'HANDLER: After Undelete Completed');
    }
}