@isTest
private class AccountSearchControllerTest {
    @isTest
    static void testSearchAccounts() {
        // Test data setup
        Account acc1 = new Account(Name='Test1', Type='Customer', Industry='Technology');
        Account acc2 = new Account(Name='Test2', Type='Partner', Industry='Banking');
        insert new List<Account>{acc1, acc2};

        // Test with Name filter
        Test.startTest();
        List<Account> results = AccountSearchController.searchAccounts('Test1', null, null);
        Test.stopTest();
        System.assertEquals(1, results.size());

        // Test with Type filter
        Test.startTest();
        results = AccountSearchController.searchAccounts(null, 'Customer', null);
        Test.stopTest();
        System.assertEquals(1, results.size());

        // Test with Industry filter
        Test.startTest();
        results = AccountSearchController.searchAccounts(null, null, 'Technology');
        Test.stopTest();
        System.assertEquals(1, results.size());
    }
}