public class SOSLBasics {
    
    public List<Account> accs {set;get;}
    public List<Contact> cons {set;get;}
    public List<Opportunity> ops {set;get;}
   
    public void basicSOSLSearch()
    {
        accs = new List<Account>();
        cons = new List<Contact>();
        ops = new List<Opportunity>();
        List<List<SObject>> searchResult = [FIND 'test' IN ALL FIELDS RETURNING Account(Name,Industry),Contact(FirstName,LastName),Opportunity(Name,StageName)];
        accs =((List<Account>) searchResult[0]);
        cons = ((List<Contact>)searchResult[1]);
        ops = ((List<Opportunity>)searchResult[2]);
    }
    
}