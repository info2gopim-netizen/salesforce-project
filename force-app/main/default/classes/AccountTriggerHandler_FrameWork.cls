/*  
    Class     : AccountTriggerHandler
    Developer : 
    Date      : 
    Comment   : This abstract class has partial implementation of TriggerHandler.
                The logic that's common to Account Trigger Handlers should be placed here.
    TestClass : Any test class on Account will cover
*/
public abstract class AccountTriggerHandler_FrameWork implements TriggerHandler{
    protected List<Account> oldAccounts = Trigger.Old;  
    protected List<Account> newAccounts = Trigger.New;  
    protected Map<Id, Account> oldAccountsMap = (Map<Id, Account>)Trigger.oldMap;  
    protected Map<Id, Account> newAccountsMap = (Map<Id, Account>)Trigger.newMap;
}