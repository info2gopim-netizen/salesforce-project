public with sharing class AccountTriggerHandler {
    
    private integer iBatchSize = 0;
    private Boolean isTriggerExecuting;
    public static Boolean isFirstTimeRunning = true;
    
    public static void onBeforeInsert(List<Account> newTriggerList, List<Account> oldAccountList, Map<Id,Account> newTriggerMap, Map<Id,Name> oldTriggerMap) {
        System.debug('*****onBeforeInsert***newTriggerList***'+ newTriggerList+'****oldAccountList****'+oldAccountList+'****newTriggerMap***'+ newTriggerMap.keySet() + '*****oldTriggerMap***'+ oldTriggerMap);        
        if(newTriggerList.size() > 0){
            for(Account acct: newTriggerList){
                acct.Industry = 'Energy';
            }
        }
        
    }
    
    public static void onBeforeUpdate(List<Account> newTriggerList, List<Account> oldAccountList, Map<Id,Account> newTriggerMap, Map<Id,Name> oldTriggerMap) {
        System.debug('*****onBeforeUpdate***newTriggerList***'+ newTriggerList+'****oldAccountList****'+oldAccountList+'****newTriggerMap***'+ newTriggerMap + '*****oldTriggerMap***'+ oldTriggerMap);        
    }
    public static void onBeforeDelete(List<Account> newTriggerList, List<Account> oldAccountList, Map<Id,Account> newTriggerMap, Map<Id,Name> oldTriggerMap) {
        System.debug('*****onBeforeDelete***newTriggerList***'+ newTriggerList+'****oldAccountList****'+oldAccountList+'****newTriggerMap***'+ newTriggerMap + '*****oldTriggerMap***'+ oldTriggerMap);        
    }
    public static void onAfterInsert(List<Account> newTriggerList, List<Account> oldAccountList, Map<Id,Account> newTriggerMap, Map<Id,Name> oldTriggerMap) {
        System.debug('*****onAfterInsert***newTriggerList***'+ newTriggerList+'****oldAccountList****'+oldAccountList+'****newTriggerMap***'+ newTriggerMap + '*****oldTriggerMap***'+ oldTriggerMap);        
    }
    
    public static void onAfterUpdate(List<Account> newTriggerList, List<Account> oldAccountList, Map<Id,Account> newTriggerMap, Map<Id,Name> oldTriggerMap) {
        System.debug('*****onAfterUpdate***newTriggerList***'+ newTriggerList+'****oldAccountList****'+oldAccountList+'****newTriggerMap***'+ newTriggerMap + '*****oldTriggerMap***'+ oldTriggerMap);        
    }
    
    public static void onAfterDelete(List<Account> newTriggerList, List<Account> oldAccountList, Map<Id,Account> newTriggerMap, Map<Id,Name> oldTriggerMap) {
        System.debug('*****onAfterDelete***newTriggerList***'+ newTriggerList+'****oldAccountList****'+oldAccountList+'****newTriggerMap***'+ newTriggerMap + '*****oldTriggerMap***'+ oldTriggerMap);        
    }
    public static void onAfterUnDelete(List<Account> newTriggerList, List<Account> oldAccountList, Map<Id,Account> newTriggerMap, Map<Id,Name> oldTriggerMap) {
        System.debug('*****onAfterUnDelete***newTriggerList***'+ newTriggerList+'****oldAccountList****'+oldAccountList+'****newTriggerMap***'+ newTriggerMap + '*****oldTriggerMap***'+ oldTriggerMap);        
    }
}