global class DeleteDebugLogs_Batch implements Database.Batchable<sObject>, Database.AllowsCallouts {
    
    // instance member to retain state across transactions
    global Integer recordsProcessed = 0;
    global Database.QueryLocator start(Database.BatchableContext bc) {
        return Database.getQueryLocator('SELECT Id FROM Apexlog');
    }
    global void execute(Database.BatchableContext bc, List<Apexlog> scope){
        // process each batch of records
         try {
            for (Apexlog al: scope) {
                Http h = new Http();
                HttpRequest req = new HttpRequest();
                req.setEndpoint(Url.getOrgDomainUrl().toExternalForm() +
                                '/services/data/v44.0/sobjects/Apexlog/' + al.Id);
                req.setMethod('DELETE');
                req.setHeader('Authorization', 'Bearer ' + UserInfo.getSessionId());
                HttpResponse res = h.send(req);
                System.debug(res.getStatusCode());
				      // increment the instance member counter
                recordsProcessed = recordsProcessed + 1;
            } 
         }
        catch (System.CalloutException e) {
                System.debug('Error Occured in DeleteDebugLogs_Batch ' + e.getMessage());
            }
			
    }    
    global void finish(Database.BatchableContext bc){
        System.debug(recordsProcessed + ' records processed. Shazam!');
        AsyncApexJob job = [SELECT Id, Status, NumberOfErrors, 
            JobItemsProcessed,
            TotalJobItems, CreatedBy.Email
            FROM AsyncApexJob
            WHERE Id = :bc.getJobId()];
    }    
}