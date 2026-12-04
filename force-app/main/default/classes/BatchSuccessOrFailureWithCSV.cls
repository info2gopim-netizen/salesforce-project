global class BatchSuccessOrFailureWithCSV implements Database.Batchable<Sobject> , Database.Stateful {
    
    public String sFailedUpdateRecords_csv = 'Id, Error \n';
    global Database.QueryLocator start(Database.BatchableContext bc)
    {
        
        return Database.getQueryLocator('Select Id, OwnerId, Name From Account ORDER BY CreatedDate DESC LIMIT 5');
    }
    global void execute(Database.BatchableContext bc,List<Account> listAccounts)
    {
        
        List<Account> accountList = new List<Account>();
        for(Account acct: listAccounts){
            acct.Description = 'Gopi Update';
            // Logic to update fields on the Account
            accountList.add(acct);
        }
        
        List<Database.SaveResult> srList = Database.update(listAccounts, false);
        System.debug('srList '+ srList);
        for(Database.SaveResult sr : srList) {
            if (!sr.isSuccess()) {
                for(Database.Error err : sr.getErrors()) {
                    sFailedUpdateRecords_csv += sr.getId() + ',' + err.getMessage() + '\n';
                }
            } else {
                sFailedUpdateRecords_csv += sr.getId() + ',' + 'Success Records Message' + '\n';
                System.debug('sFailedUpdateRecords_csv** '+ sFailedUpdateRecords_csv);
            }
        }
        
    }
    global void finish(Database.BatchableContext bc){
        
        try {
            
            Messaging.EmailFileAttachment failedRecCsvAttachment = new Messaging.EmailFileAttachment();
            failedRecCsvAttachment.setFileName('FailedUpdateRecords.csv');
            failedRecCsvAttachment.setBody(blob.valueOf(sFailedUpdateRecords_csv));
            System.debug('sFailedUpdateRecords_csv** '+ sFailedUpdateRecords_csv);
            Messaging.SingleEmailMessage emailMsg = new Messaging.SingleEmailMessage();
            emailMsg.setSubject('BatchSuccessOrFailureWithCSV batch job completion');
            emailMsg.setToAddresses(new List<String>{'gopimarri89@gmail.com'});
            emailMsg.setPlainTextBody('Batch job UpdateProductTypeBatch has completed successfully. Attached is the list of records that could not be updated.');
            emailMsg.setFileAttachments(new List<Messaging.EmailFileAttachment> {failedRecCsvAttachment});
            Messaging.SendEmailResult [] result = Messaging.sendEmail(new Messaging.SingleEmailMessage[] {emailMsg});
            System.debug('result** '+ result);
        }
        catch (exception e) {
            System.debug('The email failed to send: ' + e.getMessage());
        }
        
        /*BatchSuccessOrFailureWithCSV updateOSLastName = new BatchSuccessOrFailureWithCSV ();
Database.executebatch(updateOSLastName, 5);*/
        
    } 
}