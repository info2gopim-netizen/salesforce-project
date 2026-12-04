@isTest
public class WithAndWithoutSharingDemoTest {
    
    // Test method for AccountControllerWithoutSharing class
    @isTest
    public static void testAccountControllerWithoutSharing() {
        // Insert test data
        List<Account> testAccounts = new List<Account>();
        testAccounts.add(new Account(Name = 'Test Account 1'));
        testAccounts.add(new Account(Name = 'Test Account 2'));
        insert testAccounts;
        
        // Call the method from AccountControllerWithoutSharing
        
        WithAndWithoutSharingDemo.AccountControllerWithoutSharing acctWithoutSharing = new WithAndWithoutSharingDemo.AccountControllerWithoutSharing();
        List<Account> accounts = acctWithoutSharing.getAllAccounts();
        
        // Assert that all accounts are returned
        System.assertEquals(testAccounts.size(), accounts.size());
    }
    
    // Test method for AccountControllerWithSharing class
    @isTest
    public static void testAccountControllerWithSharing() {
        // Insert test data
        List<Account> testAccounts = new List<Account>();
        testAccounts.add(new Account(Name = 'Test Account 1'));
        testAccounts.add(new Account(Name = 'Test Account 2'));
        insert testAccounts;
        
        // Call the method from AccountControllerWithSharing
        WithAndWithoutSharingDemo.AccountControllerWithSharing acctWithSharing = new WithAndWithoutSharingDemo.AccountControllerWithSharing();
        List<Account> accounts = acctWithSharing.getAllAccounts();
        
        // Assert that all accounts are returned
        System.assertEquals(testAccounts.size(), accounts.size());
    }
}