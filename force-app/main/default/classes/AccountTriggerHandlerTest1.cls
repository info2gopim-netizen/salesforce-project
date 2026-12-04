@isTest
public class AccountTriggerHandlerTest1 {
    
    
    private testMethod static void  delteAccountsWithOpps()
    {
        // Test data setup
        // Create an account with an opportunity, and then try to delete it
        Account acct = new Account(Name='Test Account');
        insert acct;
        Opportunity opp = new Opportunity(Name=acct.Name + ' Opportunity',
                                          StageName='Prospecting',
                                          CloseDate=System.today().addMonths(1),
                                          AccountId=acct.Id);
        insert opp;
        
        Test.startTest();
        Database.DeleteResult result = Database.delete(acct, false);
        Test.stopTest();
        System.assert(!result.isSuccess());
        System.assert(result.getErrors().size() > 0);
        System.assertEquals('Cannot delete account with related opportunities.',
                            result.getErrors()[0].getMessage());
        
    }
    
    private testMethod static void  updateAccountPhone()
    {
        // Test data setup
        // Create an account with an opportunity, and then try to delete it
        Account acct = new Account(Name='Test Account',BillingStreet = 'Yazali',BillingCity='Bapatla');
        insert acct;
        acct.Phone = '89898989898';
        update acct;
        Contact con = new Contact(FirstName=acct.Name,LastName='Delete',Phone = acct.Phone,AccountId = acct.Id,MailingStreet=acct.BillingStreet,MailingCity=acct.BillingCity);
        Test.startTest();
        Database.SaveResult result = Database.insert(con, false);
        Test.stopTest();
        System.assert(result.isSuccess());
        System.assert(result.getId() != null);
        
        
    }
    
    private static testMethod  void addErrorTestCase()
    {
        Account acct = new Account(Name='Test Account');   
        try {
            acct.Industry = 'Biotechnology';
            insert acct;
            System.assert(false, 'Expected to receive an exception.');
        } 
        catch(Exception error)
        {
            System.assert(error.getMessage().contains('Please select different industry type.'));
        }
        
    }
    
    
}