public class SOQLExample1 
{
    public List<Account> accs {set;get;}
    
    public SOQLExample1()
    {
        accs = [select Id,Name,Industry from Account];
    }
    
    public void getOffsetRecords()
    {
        accs = [select Id,Name,Industry from Account OFFSET 10];
    }
    
    public void getAllRecords()
    {
        accs = [select Name,Industry from Account ALL ROWS];//this will return all rows including deleted records
    }
    
    public void getLimit()
    {
        accs = [select Name,Industry from Account LIMIT 5];
    }
    
    public void getDeletedRecords()
    {
        accs = [select Name,Industry from Account where isDeleted=true ALL ROWS];
    }
    
    public void getAscOrderByName()
    {
        accs = [select Name,Industry from Account order by Name asc];
    }
    public void getDescOrderByIndustry()
    {
        accs = [select Name,Industry from Account order by Industry desc];
    }
    
    public void getPageNation()
    {
        accs = [select Name,Industry from Account LIMIT 10 OFFSET 5];//pagination maxmum OFFSET limit is 2000
    }
    
}