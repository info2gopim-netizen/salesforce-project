public with sharing class AccountController {
    
    @AuraEnabled(cacheable = true)
    public static List<Contact> getContacts(){
        return [SELECT Id, Name, FirstName,LastName, Phone, Email, Account.Name FROM Contact
        Where AccountId != '' Order by LastName DESC limit 10];
    }
    @AuraEnabled( cacheable = true ) 
    public static List< Account > fetchAccounts( String searchKey ) { 
     
        String strKey = '%' + searchKey + '%'; 
        return [ 
            SELECT Id, Name, Industry 
            FROM Account 
            WHERE Name LIKE: strKey LIMIT 10 
        ]; 
         
    } 

    //Fetch all related cases 
    @AuraEnabled(cacheable = true)
    public static List<Case> getCases(String accountId){
        List<Case> lstCase = new List<Case>();
        if(accountId != null){
            lstCase = [Select id, AccountId, CaseNumber, Account.Name, Contact.Name, Status, Origin  from Case Where AccountId =: accountId];
        }	
        return lstCase;
    }   

    public static List<Account> getAllActiveAccounts() {
        return [SELECT Id,Name,Active__c FROM Account WHERE Active__c = 'Yes'];
    }
    @AuraEnabled(cacheable=true)
    public static List<account>  getAccountList(){
        return [SELECT Id, Name,Phone,Industry, Rating FROM Account order by createddate desc LIMIT 10];
    }
    
    @AuraEnabled
    public static Account insertAccountMethod(Account accountObj){
        try {
            insert accountObj;
            return accountObj;
        } catch (Exception exp) {
            throw new AuraHandledException(exp.getMessage());
        }
    }
    
    @AuraEnabled
    public static void updateAccount(String recordId){
        try {
            Account accRecord = new Account(Id = recordId);
            accRecord.Industry = 'Education';
            update accRecord;
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }
    
    @AuraEnabled
    public static List<Account> saveFile(String base64Data) {
        try {
            System.debug(base64Data);
            String data = JSON.deserializeUntyped(base64Data).toString();
            list<Account> lstCCToInsert = new list<Account>();
            list<String> lstCSVLines = data.split('\n');
            for(Integer i = 1; i < lstCSVLines.size(); i++){
                Account acc = new Account();
                String csvLine = lstCSVLines[i];
                String prevLine = csvLine;
                Integer startIndex;
                Integer endIndex;
                while(csvLine.indexOf('"') > -1){
                    
                    if(startIndex == null){
                        startIndex = csvLine.indexOf('"');
                        csvLine = csvLine.substring(0, startIndex) + ':quotes:' + csvLine.substring(startIndex+1, csvLine.length());
                    }else{
                        if(endIndex == null){
                            endIndex = csvLine.indexOf('"');
                            csvLine = csvLine.substring(0, endIndex) + ':quotes:' + csvLine.substring(endIndex+1, csvLine.length());
                        }
                    }
                    
                    if(startIndex != null && endIndex != null){
                        String sub = csvLine.substring(startIndex, endIndex);
                        sub = sub.replaceAll(',', ':comma:');
                        csvLine = csvLine.substring(0, startIndex) + sub + csvLine.substring(endIndex, csvLine.length());
                        startIndex = null;
                        endIndex = null;
                    }
                }
                
                List<String> csvRowData = new List<String>();
                for(String column : csvLine.split(',')){
                    column = column.replaceAll(':quotes:', '').replaceAll(':comma:', ',');
                    csvRowData.add(column);
                }
                
                
                acc.Name = csvRowData[0];
                acc.Site = csvRowData[1];
                acc.AccountSource = csvRowData[2];
                lstCCToInsert.add(acc);
            }
            insert lstCCToInsert;
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
        return [Select Id, Name, Site, AccountSource From Account Where CreatedDate>=:Date.TODAY()];
    }
    
}