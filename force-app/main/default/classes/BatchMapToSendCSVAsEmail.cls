global class BatchMapToSendCSVAsEmail implements Database.Batchable<SObject>, Database.Stateful{ 
    
    global  Map<String, Object> mergedMap {get; set;}
    
    global BatchMapToSendCSVAsEmail(){
        mergedMap = new Map<String, Object>();
    }
    
    
    global Database.QueryLocator start(Database.BatchableContext BC) { 
        return Database.getQueryLocator('select id,accountid,FirstName,LastName,Email from Contact where accountid !=null');
    } 
    
    global void execute(Database.BatchableContext BC, List<Contact> contactList) { 
        
        Set<Id> setAcctIds = new Set<Id>();
        Map<String,Object> contactMap = new Map<String,Object>();
        for(Contact con:contactList){
            setAcctIds.add(con.AccountId);
            Map<String,Object> eachContMap = new Map<String,Object>();
            eachContMap.put('FirstName', con.FirstName);
            eachContMap.put('LastName', con.LastName);
            eachContMap.put('Email', con.Email);
            contactMap.put(con.AccountId, eachContMap);  
        }
        
        //  System.debug('contactMap**'+ JSON.serialize(contactMap));
        
        List<Account> listAccounts = [SELECT Id,Name,Industry FROM Account WHERE Id IN:setAcctIds];
        Map<String,Object> accountMap = new Map<String,Object>();
        for(Account acctObj:listAccounts){
            Map<String,Object> eachAccntMap = new Map<String,Object>();
            eachAccntMap.put('AccountName', acctObj.Name);
            eachAccntMap.put('Industry', acctObj.Industry);
            accountMap.put(acctObj.Id, eachAccntMap);  
        }
        //  System.debug('accountMap**'+ JSON.serialize(accountMap));
        // Map<String,Object> mergedMap = new Map<String,Object>();
        Map<String, Object> secondMapValue;
        for(String eachId: contactMap.keySet()){
            Map<String, Object> firstMapValue = (Map<String, Object>)contactMap.get(eachId);
            if(accountMap.get(eachId) != null){
                secondMapValue = (Map<String, Object>)accountMap.get(eachId);
            } else {
                secondMapValue = new Map<String, Object>();
                secondMapValue.put('AccountName', 'No Account');
                secondMapValue.put('Industry', 'No Industry');
            }
            
            Map<String, Object> tempMap = new Map<String, Object>();
            tempMap.putAll(firstMapValue);
            tempMap.putAll(secondMapValue);
            mergedMap.put(eachId, tempMap );
        }
        
        
        
    } 
    
    global void finish(Database.BatchableContext BC) { 
        
        Map<String, Object> finalResultMap = new Map<String, Object>();
        finalResultMap.put('FinalMap', mergedMap.values());
        
        String csvHeaderAndData = 'Industry, AccountName, Email, LastName , FirstName \n';
        
        for( Object eachRecordMap: mergedMap.values()){
            Map<String, Object> eachRecord = (Map<String, Object>)eachRecordMap;
            string recordString = '"'+String.valueOf(eachRecord.get('Industry'))+'","'+String.valueOf(eachRecord.get('AccountName'))+'","'+String.valueOf(eachRecord.get('Email'))+'","'+String.valueOf(eachRecord.get('LastName'))+'","'+String.valueOf(eachRecord.get('FirstName'))+'"\n';
            csvHeaderAndData = csvHeaderAndData +recordString;
        } 
        
        System.debug('finalResultMap JSON String** '+  JSON.serialize(finalResultMap));    
        try {
            
            Messaging.EmailFileAttachment failedRecCsvAttachment = new Messaging.EmailFileAttachment();
            failedRecCsvAttachment.setFileName('AccountAndContactsReport.csv');
            failedRecCsvAttachment.setBody(blob.valueOf(csvHeaderAndData));
            Messaging.SingleEmailMessage emailMsg = new Messaging.SingleEmailMessage();
            emailMsg.setSubject('BatchMapToSendCSVAsEmail batch job completion');
            emailMsg.setToAddresses(new List<String>{'gopimarri89@gmail.com'});
            emailMsg.setPlainTextBody('Batch job BatchMapToSendCSVAsEmail has completed successfully. Attached is the list of records that could not be updated.');
            emailMsg.setFileAttachments(new List<Messaging.EmailFileAttachment> {failedRecCsvAttachment});
            Messaging.SendEmailResult [] result = Messaging.sendEmail(new Messaging.SingleEmailMessage[] {emailMsg});
            System.debug('result** '+ result);
        }
        catch (exception e) {
            System.debug('The email failed to send: ' + e.getMessage());
        }
    }
    
}