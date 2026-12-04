public class AccountTriggerHandler1 {  
    
    public static Boolean isTriggerExecuted = false;
    
    /*Requirement: Whenever, phone number gets updated in Account object, all the related Contacts should also be updated with same phone number.*/    
    public static void UpdateContactPhoneFromAccount(List<Account> listNewAccts,List<Account> listOldAccts)
    {
        List<Contact> consToUpdate = new List<Contact>();
        Set<Id> acctIds = new Set<Id>();
        if(Trigger.new !=null){
            for(Integer i=0;i<listNewAccts.size();i++){
                if(listOldAccts[i].phone != listNewAccts[i].phone){
                    acctIds.add(Trigger.New[i].Id);
                }
                
            }
        }
        System.debug('acctIds**'+acctIds);
        if(acctIds.size() > 0){
            for(Account acct: [SELECT Id,Phone,(SELECT Phone From Contacts) FROM Account WHERE ID IN:acctIds]){
                System.debug('Acc'+ acct);
                if(acct.Contacts.size() > 0){
                    for(Contact con: acct.contacts){
                        con.Phone = acct.phone;
                        consToUpdate.add(con);
                    }
                }
            } 
        }
        update consToUpdate;
        
    }    
    


/* When Account is inserted same time insert contact and opportunity with the Account Name and Phone*/
public static void createContactOpptAndFromAccount(List<Account> listNewAccts){
    
    List<Opportunity> insertOpps = new List<Opportunity>();
    List<Contact> insertCons = new List<Contact>();
    List<SObject> sbjList = new List<SObject>();
    
    if(listNewAccts.size() > 0)
    {
        for(Account acct: listNewAccts)
        {
            Contact cons = new Contact();
            cons.FirstName = acct.Name;
            cons.AccountId = acct.Id;
            cons.LastName = acct.Name;
            cons.MailingStreet = acct.BillingStreet;
            cons.MailingCity = acct.BillingCity;
            cons.phone = acct.phone;
            sbjList.add(cons);
            
            Opportunity opps = new Opportunity();
            opps.Name = acct.Name;
            opps.AccountId = acct.Id;
            opps.Amount = 223;
            opps.StageName = 'Closed Won';
            opps.CloseDate = System.today();
            sbjList.add(opps);
        }
        
        if(sbjList.size() > 0)
        {
            insert sbjList;
        }
        
    }
    
}

//Check the account Industry value should not be Agriculture validations before insert record to salesforce
public static void addErrorDemo(List<Account> listNewAccts)
{
    if(listNewAccts.size() > 0){
        
        For(Account acct: listNewAccts)
        {
            if(acct.Industry == 'Biotechnology')
            {
                acct.AddError('Please select different industry type.');
            }                   
        }
    }
}

//updates the Description field for each account before inserting record to database

public static void updateAccountDescrition(List<Account> listNewAccts)
{
    if(listNewAccts.size() > 0){
        
        For(Account acct: listNewAccts)
        {
            acct.Description = 'New description from Trigger';
        }
    }
}

//Add an opportunity for each account if it doesn't already have one.
public static void addRelatedOppsRecords(List<Account> listNewAccts)
{
    List<Opportunity> insertOppsList = new List<Opportunity>();
    
    for(Account acc: [SELECT Id,Name FROM Account Where ID IN:Trigger.New AND ID NOT IN (SELECT AccountId FROM Opportunity)]){
        
        insertOppsList.add(new Opportunity(Name = acc.Name + 'Opportunity',closeDate=System.today().addMonths(1),AccountId = acc.Id,StageName = 'Prospecting'));
        
    }
    if(insertOppsList.size() > 0)
    {
        insert insertOppsList;
    }
    
}

// Prevent the deletion of accounts if they have related opportunities.  
public static void accountDeletion(List<Account> listOldAccts,Map<Id,Account> listOldMap)
{
    for (Account a : [SELECT Id FROM Account WHERE Id IN (SELECT AccountId FROM Opportunity) AND Id IN :listOldAccts])
    {
        listOldMap.get(a.Id).addError('Cannot delete account with related opportunities.');
    }
    
}

//Undelete accounts sample
public static void undeleteAcctRecords(List<Account> listoldAccts)
{
    if(listoldAccts.size()>0)
    {
        List<Contact> listCons = [Select Id,Name from Contact where AccountId IN:GlobalUtilities.getUniqueIds(listoldAccts)];
        undelete listCons;
    }
    
}

//I want to write trigger to enable a checkbox in contact whenever its Account is modified(updated). after upate event
public static void updateCheckboxOnContact(){
    // trigger accountcontat on Account (after update){
    List<Contact> contactList = new List<Contact>();
    List<Contact> contactList1 = new List<Contact>();
    for(Account acc: [SELECT Id,(SELECT Id/*,checkbox__c*/ FROM Contacts) FROM Account WHERE Id in: Trigger.new]){
        If(acc.Contacts.size()>0){
            contactList.addAll(acc.Contacts);
        }
    }
    for(contact c:contactList){
        // c.checkbox__c=true;
        contactList1.add(c);
    }
    update contactList1;
    
}

}