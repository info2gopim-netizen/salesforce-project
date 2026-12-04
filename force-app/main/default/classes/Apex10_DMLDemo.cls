public class Apex10_DMLDemo {
    
    /**Insert DML Demo***/
    public static void insertDemo(){
        
        Lead l = new Lead(Company='MGR',LastName='GOPI');
        insert l;
        System.debug('Lead Id>>>'+l.Id);
    }
    
    /**DML Update Demo***/
    public static void updateDemo(){
        
        Account a = new Account(Name='Acme2');
        insert(a);
        Account myAcct = [SELECT Id,Name,BillingCity FROM Account WHERE Name= 'Acme2' LIMIT 1];
        myAcct.BillingCity = 'San Francisco';
        try {
            update myAcct;
        }
        catch (DmlException e) {
            
            System.debug('Error occured'+ e.getMessage());
        }
        
    }
    
     /**DML Upsert Demo***/
    public static void upsertDemo(){
        
        Account[] acctsList = [SELECT Id,Name,BillingCity FROM Account WHERE BillingCity = 'Bombay'];
        for (Account a : acctsList)
        {a.BillingCity = 'Mumbai';}
        Account newAcct = new Account(Name = 'Acme', BillingCity ='San Francisco');
        acctsList.add(newAcct);
        
        try {
            upsert acctsList;
        } 
        catch (DmlException e) {
            
            System.debug('Error occured'+ e.getMessage());
        }
        
    }
    
     /**DML Delete Demo***/
    public static void deleteDemo(){
        
        Account[] webAccts = [SELECT Id,Name FROM Account WHERE Name ='DotCom'];
        try {
            delete webAccts;
        } 
        catch (DmlException e) {
            // Process exception here
            System.debug('Error occured'+ e.getMessage());
        }
        
    }
    
     /**DML undelete Demo***/
    public static void undeleteDemo(){
        
        Account[] savedAccts = [SELECT Id, Name FROM Account WHERE Name ='Trump'  ALL ROWS];
        try {
            undelete savedAccts;
        } 
        catch (DmlException e) {
            
            System.debug('Error occured'+ e.getMessage());
        }
        
    }
    
    /**Merges up to three records of the same type into one of the records, deleting the others, and re-parenting any related records*/
    public static void mergeDemo(){
        
        List<Account> ls = new List<Account>{new Account(name='Acme Inc.'),new Account(name='Acme') };                                        
            insert ls;
        
        // Queries to get the inserted accounts 
        Account masterAcct = [SELECT Id, Name FROM Account WHERE Name = 'Acme Inc.' LIMIT 1];
        Account mergeAcct = [SELECT Id, Name FROM Account WHERE Name = 'Acme' LIMIT 1];
        
        // Add a contact to the account to be merged
        Contact c = new Contact(FirstName='Joe',LastName='Merged');
        c.AccountId = mergeAcct.Id;
        insert c;
        
        try {
            merge masterAcct mergeAcct;
        } 
        catch (DmlException e) {
            // Process exception
            System.debug('An unexpected error has occurred: ' + e.getMessage()); 
        }
        
    }
    
     /**DML merge Demo***/
    public static void mergeAccontsDemo(){
        
        List<Account> acctObj = new List<Account>{new Account(Name='Pranav'),
            new Account(Name='Pranav Marri')};
                insert acctObj;
        //Account masterAcct1 = [SELECT Id,Name from Account Where Name='Pranav Marri'];  new Account(Name='Pranav Marri'),
        Account masterAcct2 = [SELECT Id,Name from Account Where Name='Pranav Marri'];
        Account masterAcct3 = [SELECT Id,Name from Account Where Name='Pranav'];
        
        try{
            merge masterAcct2 masterAcct3;
            System.debug('Merge AccountId masterAcct2>>'+masterAcct2.Id +' masterAcct3'+masterAcct3.Id);
        }
        catch(DMLException e){
            System.debug('Error occured'+ e.getMessage());
        }
        
    }
    
}