public class WrapperClassDemo {
    
    public List<WrapperAccount> wrapAcctObjlst {set;get;}
    public List<Account> selectedAccounts {set;get;}
    
    //Add list of accounts to wrapper class
    public WrapperClassDemo()
    {
        if(wrapAcctObjlst == null)
        {
            wrapAcctObjlst = new List<WrapperAccount>();
            for(Account accts: [SELECT id,name,billingcity,phone FROM Account LIMIT 10] )
            {
                wrapAcctObjlst.add(new WrapperAccount(accts));
            }
        }    
    }
    
    //on button click it will show the list of records what we have selected.
    public PageReference processSelected(){    
        
        selectedAccounts = new List<Account>();
        for(WrapperAccount wrapacctObj: wrapAcctObjlst)
        {
            if(wrapacctObj.isSelected == true){
                selectedAccounts.add(wrapacctObj.acctObj);
            }
            
        }
        return null;
    }
    
    
    
    
    
    //Wrapper class for account.    
    public class WrapperAccount
    {
       public Boolean isSelected {set;get;}
       public Account acctObj {set;get;}
        
        public WrapperAccount(Account acct)
        {
            isSelected = false;
            acctObj = acct;
            
        } 
    }
}