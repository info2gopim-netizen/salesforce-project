public class Apex7_SObjectsDemo {
    
    public static void createAccount()
    {
        Account sobj = new Account(Name = 'MGRFarm',Industry='Hospitality');
        sobj.NumberOfEmployees = 20;
        insert sobj;       
    }
    
    public static void createAccountWithSobject()
    {
        SObject sobj = new Account(Name = 'MGRFarm1',Industry='Hospitality');
        insert sobj;       
    }
    public static void sobjectTypeCastingDemo()
    {
        account a = new account();
        a.name='deletemenow';
        sobject so;
        so=a;
        insert so;
    }
    
    public static void updateBulkRecords()
    {
        List<Contact> consListupdate = new List<Contact>();
        List<Account> accts = [SELECT Id,Name,phone,BillingStreet,BillingCity FROM Account LIMIT 2];
        Map<Id,Account> mapAccount = new Map<Id,Account>(accts);
        List<Contact> consList = [SELECT MailingStreet, MailingCity,Phone, AccountId FROM Contact WHERE AccountId IN : mapAccount.keySet()];
        
        for(Contact con: consList)
        {
            con.MailingStreet = mapAccount.get(con.AccountId).BillingStreet;
            con.MailingCity = mapAccount.get(con.AccountId).BillingCity;
            con.phone = mapAccount.get(con.AccountId).phone;
            consListupdate.add(con);
        }
        update consListupdate;
        
    }
    
}