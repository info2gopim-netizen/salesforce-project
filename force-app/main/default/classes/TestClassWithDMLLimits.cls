@isTest
public class TestClassWithDMLLimits
{
    public static testMethod void create70Accts()
    {
        Account acctObj = null;
        Integer numAccts = 148;
        for(Integer i=0;i<numAccts;i++)
        {
            acctObj = new Account();
            acctObj.Name = 'TestAccountName'+i; 
            acctObj.AccountNumber = '89808909090';
            insert acctObj;
        }
       test.startTest();
        Contact consObj = null;
        Integer numCons = 148;        
        for(Integer i=0;i<numCons;i++)
        {
            consObj = new Contact();
            consObj.FirstName = 'Gopi'+i; 
            consObj.LastName = 'Test';
            consObj.Phone = '54668888';
            insert consObj;
        }
       test.stopTest();
    }
    
    public static testMethod void create70Contacts()
    {
        Integer numCons = 70;
        Contact consObj = null;
        
        for(Integer i=0;i<numCons;i++)
        {
            consObj = new Contact();
            consObj.FirstName = 'Gopi'+i; 
            consObj.LastName = 'Test';
            consObj.Phone = '54668888';
            insert consObj;
        }
        
    }
    
    public static testMethod void create70Oppts()
    {
        Opportunity oppsObj = null;
        Integer numopps = 70;
        
        for(Integer i=0;i<numopps;i++)
        {
            oppsObj = new Opportunity();
            oppsObj.Name = 'MyOpportunity'+i; 
            oppsObj.Amount = 223;
            oppsObj.StageName = 'Closed Won';
            oppsObj.CloseDate = System.today();
            insert oppsObj;
            
        }
    }
    
}