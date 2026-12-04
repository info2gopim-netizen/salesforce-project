/*  Use below code to run batch apex
REST_BatchApexCalloutDemo bce = new REST_BatchApexCalloutDemo();
Database.executeBatch(bce, 5);
*/
global class REST_BatchApexCalloutDemo implements Database.Batchable<sObject>, Database.AllowsCallouts
{
    public String query = 'Select ID, Name from Account limit 10';
    
    global Database.QueryLocator start(Database.BatchableContext bc)
    {
        return Database.getQueryLocator(query);
    }
    
    global  void execute(Database.BatchableContext bc,List<Account> records)
    {
        for(integer i=0; i < records.size();i++)
        {
            try
            {
                HttpRequest requestParams = new HttpRequest();
                String endPoint = Label.ContactsEndpointURL;
                requestParams.setEndpoint(endPoint);
                requestParams.setMethod('GET');
               // requestParams.setHeader('Content-Type', 'application/json');
                
                Http http = new Http();
                HttpResponse  response = http.send(requestParams);
                if(response.getStatusCode() == 200)
                {
                    String customerXMLResp = response.getBody();
                    System.debug('Succesfully Invoked REST Service.Response is ==> :' + customerXMLResp ); 
                }
            }
            catch(Exception e)
            {
                System.debug('Error:' + e.getMessage() + 'LN:' + e.getLineNumber() );   
            }
        }
        
    }
    
    global void finish(Database.BatchableContext bc)
    {
        
    }
}