/** This Class is used to delete the DebugLogs from Organization**
* It Will iterate each batch 100 reason for 100 is API Limit
*/

global class DeleteDebugLogs_Demo implements Database.Batchable<SObject>,Database.AllowsCallouts,Database.stateful
{
    private Static String queryString = 'SELECT Id FROM Apexlog';
    private Map<Id,String> errMsgMap = new Map<Id,String>();
    public Integer recordsProcessed = 0;
    private Map<Integer,String> errorDetails;
    
    global static Database.QueryLocator start(Database.BatchableContext context)
    {
        return Database.getQueryLocator(queryString);
    }
    
    global void execute(Database.BatchableContext contxt,List<Apexlog> listObj)
    {
        try{
            for(ApexLog log: listObj){
                
                Http httpObj = new Http();
                HttpRequest req = new HttpRequest();
                req.setEndpoint(url.getOrgDomainUrl().toExternalForm() +'/services/data/v44.0/sobjects/Apexlog/' + log.Id);
                req.setMethod('DELETE');
                req.setHeader('Authorization', 'Bearer ' + UserInfo.getSessionId());
                HttpResponse resp = httpObj.send(req);
                recordsProcessed = recordsProcessed+1;
                if(resp.getStatusCode() == 200)
                {
                    System.debug('Successfully Deleted Records and Record count is '+recordsProcessed);
                }else
                {
                    errorDetails = new Map<Integer,String>{resp.getStatusCode()=>resp.getBody()};
                        }
            }
            
        }
        catch(CalloutException expCallout)
        {
            System.debug('Callout Exception occured>>>'+ expCallout.getMessage());
        }
        
    }
    
    global void finish(Database.BatchableContext bc)
    {
        System.debug(recordsProcessed + ' records processed.>>>!');
        AsyncApexJob job = [SELECT Id, Status, NumberOfErrors, JobItemsProcessed,
                            TotalJobItems, CreatedBy.Email
                            FROM AsyncApexJob
                            WHERE Id = :bc.getJobId()];
        Messaging.SingleEmailMessage email = new Messaging.SingleEmailMessage();
        String[] toAddress  = new String[]{'gopimarri89@gmail.com'};
        email.setToAddresses(toAddress);
        //email.setTargetObjectId(UserInfo.getUserId());
        email.setSubject('TotalNumber of records processed from batch job ======>   '+recordsProcessed);
        email.setPlainTextBody('Job Status>>>>'+ job.Status);
        
        Messaging.sendEmail(new Messaging.SingleEmailMessage[]{email});
        
    }
    
}
/** run below code from Anonymous block
* DeleteDebugLogs_Demo deleteObj = new DeleteDebugLogs_Demo();
* Database.execute(deleteObj,1);
*/