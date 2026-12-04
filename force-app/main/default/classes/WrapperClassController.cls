public class WrapperClassController 
{
    public List<AccountWrapper> listAccountWrapper{set;get;}
    public List<Account> selectedAccounts{set;get;}
    
    public WrapperClassController()
    {
        listAccountWrapper = new List<AccountWrapper>();
        searchRecords();
    }
    
    //This method uses a simple SOQL query to return a List of Accounts
    public void searchRecords()
    {
        listAccountWrapper.clear();
        for(Account a:[select Name,BillingStreet,Website,Phone,Active__C from Account limit 10])
        {
            listAccountWrapper.add(new AccountWrapper(a));
        }
    }
    
      //We create a new list of Accounts that we be populated only with Accounts if they are selected,
    public void processSelectedRecords()
    {
        selectedAccounts = new List<Account>();
        selectedAccounts.clear();    
         //We will cycle through our list of AccountWrapper and will check to see if the selected property is set to true, if it is we add the Account to the selectedAccounts list
        for(AccountWrapper accWrapperObj:listAccountWrapper)
        {
            if(accWrapperObj.selected == true)
            {
                selectedAccounts.add(accWrapperObj.acc);
                
            }
        }
    }
    
    public void activateData()
    {
        for(Account a:selectedAccounts)
        {
            a.Active__c = 'Yes';
        }
        update selectedAccounts;
        searchRecords();
    }
    
    public void deActivateData()
    {
        for(Account a: selectedAccounts)
        {
            a.Active__c = 'No';
        }
        update selectedAccounts;
        searchRecords();
        
    }
    
    // This is our wrapper/container class. A container class is a class, a data structure, or an abstract data type whose instances are collections
    //  of other objects. In this example a wrapper class contains both the standard salesforce object Account and a Boolean value
    public class AccountWrapper
    {
        public Account acc{set;get;}
        public Boolean selected{set;get;}
        //This is the contructor method. When we create a new AccountWrapper object we pass a Account that is set to the acc property. We also set the selected value to false
        public AccountWrapper(Account a)
        {
            acc = a;
            selected = false;
            
        }
    }
    
}