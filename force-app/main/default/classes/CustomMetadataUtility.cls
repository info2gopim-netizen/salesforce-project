public class CustomMetadataUtility {
    
    public static void fieldsMethod(){
        List<Account> accountList = [SELECT  FIELDS(STANDARD), Active__c FROM ACCOUNT LIMIT 200];
        System.debug(' accountList \n '+accountList);
    }
    
    public static void beforeSprin21(){
        // Before Sprint 21
        List<UserCredintial__mdt> enabler = [SELECT Id,MasterLabel, DeveloperName, QualifiedApiName
                                                  FROM UserCredintial__mdt];
        System.debug('--enabler->'+enabler);
    }
    // After Sprint 21
    public static void getAll(){
        Map<String, UserCredintial__mdt> allRecordMap = UserCredintial__mdt.getAll();
        for( UserCredintial__mdt enbler : allRecordMap.values()){
            
        }
        System.debug(' allRecordMap \n '+allRecordMap);
    }
    
    public static void getInstance(String recordId){
        //recordId = 'm090o0000008fTtAAI';
        UserCredintial__mdt record = UserCredintial__mdt.getInstance(recordId);
        System.debug(' record \n '+record);
    }
    public static void getInstanceByDeveloperName(String label){
        UserCredintial__mdt record = UserCredintial__mdt.getInstance(label);
        System.debug(' record label \n '+record);
    }
    
}