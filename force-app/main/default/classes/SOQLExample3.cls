public class SOQLExample3 {
    
    public List<Account> accs {set;get;}
    public String accName {set;get;}
    public String accIndustry {set;get;}
    
    public void search()
    {
        accs = [select Name,Industry from Account where Name=:accName and Industry=:accIndustry];
    }
    
    public void dynamicSearch()
    {
        String query = 'select Name,Industry from Account';
        if((accName != null && accName != '') && (accIndustry != null && accIndustry != ''))
        {
            query = query+' where Name=\''+accName+'\' and Industry=\''+accIndustry+'\'';
        }
        else
        {
            if(accName != null && accName != '')
            {
                query = query + ' where Name =\''+accName+'\'';
            }
            else if(accIndustry != null && accIndustry != '')
            {
                query = query + ' where Industry=\''+accIndustry+'\'';
            }
        }
        
        accs = Database.query(query);
    }
}