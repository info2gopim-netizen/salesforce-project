/** This class is used to update the contact description if they don't any preivouse description**/
global class BatchApexDemo implements Database.Batchable<sobject>,Database.stateful,Schedulable {
    
    private Integer recordsProcessed = 0;
    private String QUERY_STRING = 'SELECT id,Name,Email,Phone,Description FROM Contact';
    private String CONTACT_DESCRIPTION = 'Welcome to Salesforce contacts and this is updated by MGR.';
    private Map<Id,String> errorDetails =  new Map<Id,String>();
    
    
    global Database.QueryLocator start(Database.BatchableContext bc){
        return Database.getQueryLocator(QUERY_STRING);
    }
    
    global void execute(Database.BatchableContext bc,List<Sobject> scopObj){
        
          //If you call future method from execute method you will get below error
          //System.AsyncException: Future method cannot be called from a future or batch method: GlobalUtilities.sendEmail()
      
        //GlobalUtilities.sendEmail();//Calling future method.
        
        List<Contact> updateConslist = new List<Contact>();
        
        try{
            for(SObject sobj: scopObj)
            {
                Contact con = (Contact)sobj;
                if(con.Description == null){
                    con.Description = CONTACT_DESCRIPTION;
                }
                updateConslist.add(con);
            }
            //If update contacts list is not empty then save records
            if(!updateConslist.isEmpty()){
                Database.SaveResult[] updaterslt = Database.update(updateConslist, false);
                
                                /* //Iterate each record save result
                for(Database.SaveResult resultObj: updaterslt){
                //If result is successful
                if(resultObj.isSuccess()){
                System.debug('Record Inserstion is successful!! Record Id is>>>>> '+ resultObj.getId());
                }else 
                {
                //If Result is failed due to some error
                for(Database.Error err: resultObj.getErrors()){
                
                System.debug('The following error has occurred.');                    
                System.debug(err.getStatusCode() + ': ' + err.getMessage());
                System.debug('Account fields that affected this error: ' + err.getFields());
                errorDetails = new Map<Id,String>{resultObj.getId()=>err.getMessage()};
                
                }
                
                }
                }*/
                for(Integer i=0;i<updaterslt.size();i++){
                    
                    if(updaterslt.get(i).isSuccess()){
                        
                        System.debug('Record Inserstion is successful!! Record Id is>>>>> '+ updaterslt.get(i).getId());
                        
                    }
                    else if(!updaterslt.get(i).isSuccess()){
                        
                        Database.Error error = updaterslt.get(i).getErrors().get(0);
                        String failedError = error.getMessage();
                        errorDetails.put(updateConslist.get(i).Id,failedError);
                        
                    }
                    
                }
                System.debug('errorDetails'+errorDetails);
            }
            
        }
        catch(Exception e)
        {
            System.debug('Exception occured'+e.getMessage());
            //errorDetails = new Map<Id,String>{e.getLineNumber()=>e.getMessage()};
        }
        
    }
    
    global void finish(Database.BatchableContext bc){
                /*Any other alternate way to implement  to call future method from Batch Apex?
        Yes,Only from finish method can be called.
        
        If we try to call from execute method ,We will not get any compilation error but in run time we will
        get below error
        "First error: Future method cannot be called from a future or batch method: DT_Utility.sendEmail()"*/
       // GlobalUtilities.sendEmail();//Calling future method.
        GlobalUtilities.sendEmailFromFinish(bc.getJobId(),errorDetails);
    }
    
    global void execute(SchedulableContext contxt){
        
        BatchApexDemo schedObj = new BatchApexDemo();
        Database.executeBatch(schedObj, 2);
        
    }
}