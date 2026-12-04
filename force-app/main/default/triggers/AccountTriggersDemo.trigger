trigger AccountTriggersDemo on Account (before insert,before update,after insert,after update,before delete,after delete,after unDelete) {
    
    System.debug('Trigger Operation Type>>>'+ Trigger.operationType);//BEFORE_INSERT, BEFORE_UPDATE, BEFORE_DELETE,AFTER_INSERT, AFTER_UPDATE, AFTER_DELETE, and AFTER_UNDELETE
    
    Switch on Trigger.operationType
    {
        when BEFORE_INSERT
        {
            //Check the account Industry value should not be Agriculture validations before insert record to salesforce
            // AccountTriggerHandler.addErrorDemo(Trigger.New);
            //updates the Description field for each account before inserting record to database
            // AccountTriggerHandler.updateAccountDescrition(Trigger.New);
        }
        when AFTER_INSERT
        {
            // When Account is inserted same time insert contact and opportunity with the Account Name and Phone
            //   AccountTriggerHandler.createContactOpptAndFromAccount(Trigger.New);
            //Add an opportunity for each account if it doesn't already have one.
            //AccountTriggerHandler.addRelatedOppsRecords(Trigger.New);
            
            // When Account is inserted same time insert contact and opportunity with the Account Name and Phone
            //  AccountTriggerHandler.createContactOpptAndFromAccount(Trigger.New);
        }
        when AFTER_UPDATE
        {
        // AccountTriggerHandler.UpdateContactPhoneFromAccount(Trigger.New,Trigger.Old);   
        }
    }
        
        /*
//updates the Description field for each account before inserting record to database
if(Trigger.isBefore && Trigger.isInsert)
{
AccountTriggerHandler.updateAccountDescrition(Trigger.New);

}

//Requirement: Whenever, phone number gets updated in Account object, all the related Contacts should also be updated with same phone number. 
if(Trigger.isAfter && Trigger.isUpdate)
{
AccountTriggerHandler.UpdateContactPhoneFromAccount(Trigger.New,Trigger.Old);
}
// When Account is inserted same time insert contact and opportunity with the Account Name and Phone
if(Trigger.isAfter && Trigger.isInsert)
{
AccountTriggerHandler.createContactOpptAndFromAccount(Trigger.New);
}


//Add an opportunity for each account if it doesn't already have one.
if(Trigger.isAfter && Trigger.isUpdate)
{
AccountTriggerHandler.addRelatedOppsRecords(Trigger.New);
}

//Prevent the deletion of accounts if they have related opportunities.
if(Trigger.isBefore && Trigger.isDelete)
{
AccountTriggerHandler.accountDeletion(Trigger.Old,Trigger.oldMap);
}*/
    }