public class AccountDetailsByNameController 
{
    public String accountName ;
    public List<Account> accsList {set;get;}
    
    public void getAccountDetailsByName()
    {
        accsList = [Select Id,Name,Phone,Industry from Account where Name LIKE :accountName+'%'];
        System.debug('accsList'+accsList);
    }
    
     public void setaccountName(String nm)
	 {
	   accountName = nm;
	 }
	 
	 public String getaccountName()
	 {
	    return accountName;
	 }

}