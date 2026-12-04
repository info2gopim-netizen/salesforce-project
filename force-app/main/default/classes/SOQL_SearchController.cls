public class SOQL_SearchController 
{
    public String searchName{set;get;}
    public List<Account> accList{set;get;}
    public String soqltxt;
    public Account objacc{set;get;}
    public Boolean isDisplayed{set;get;}
    public List<SelectOption> listAccNameOpts{set;get;}
    
    public SOQL_SearchController()
    {
        objacc = new Account();
        accList = new List<Account>();
        isDisplayed = false;
        
        //Below piece of code will create dynamic Select Options in Visualforce Page
        listAccNameOpts = new List<SelectOption>();
        for(Account accname : [Select Name,Type from Account where Name !=null Limit 10] )
        {
            listAccNameOpts.add(new SelectOption(accname.Name,accname.Name));
        }
    }
    
    public PageReference doSearch() 
    {
        soqltxt = '';
        soqltxt = soqltxt + 'Select Name,Industry,Phone,Type from Account ';
        soqltxt = soqltxt + 'where Name =' +'\''+searchName+'\'';
        System.debug('soqltxt ==> '+ soqltxt);
        accList = Database.query(soqltxt);
        if(accList.size() > 0)
        {
            isDisplayed = true;
        }
        else
        {
            ApexPages.Message errMessage = new ApexPages.Message(ApexPages.Severity.ERROR, Label.ErrorMessage);
            ApexPages.addMessage(errMessage);
            isDisplayed = false;
        }
        return null;
    }
    
}