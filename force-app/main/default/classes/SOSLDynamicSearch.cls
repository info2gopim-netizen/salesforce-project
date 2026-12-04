public class SOSLDynamicSearch
{
    public String searchVal {set;get;}
    public List<Account> accs {set;get;}
    public List<Contact> cons {set;get;}
    public List<Opportunity> ops {set;get;}
    
    public void dynamicSOSLSearch()
    {
        String query ;
        String defaultValue = 'test';
        accs = new List<Account>();
        cons = new List<Contact>();
        ops = new List<Opportunity>();
        try
        {
            if(searchVal!='' && searchVal !=null)
            {
                query = 'FIND \''+searchVal+'\' IN ALL FIELDS RETURNING Account(Name,Industry),Contact(FirstName,LastName),Opportunity(Name,StageName)';
                system.debug('Query : '+ query);
                ApexPages.addMessage(new ApexPages.message(ApexPages.Severity.CONFIRM,'Records found for you Search Value!.'));
            }
            else 
            {
                query = 'FIND \''+defaultValue+'\' IN ALL FIELDS RETURNING Account(Name,Industry),Contact(FirstName,LastName),Opportunity(Name,StageName)';
                ApexPages.addMessage(new ApexPages.message(ApexPages.Severity.ERROR,'Please enter at least two characters..'));
            }
            List<List<SObject>> searchResult = Search.query(query);
            system.debug('Query Result : '+ searchResult);
            accs =((List<Account>) searchResult[0]);
            cons = ((List<Contact>)searchResult[1]);
            ops = ((List<Opportunity>)searchResult[2]);
            
        }
        Catch(Exception e)
        {
            ApexPages.addMessage(new ApexPages.message(ApexPages.Severity.ERROR,e.getMessage())) ;      
            
            ApexPages.Message errorMessage = new ApexPages.Message(ApexPages.severity.ERROR,'An error has occured searching value in salesforce.');
            ApexPages.addMessage(errorMessage);
        }
        
    }
    
}