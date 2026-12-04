public with sharing class CaseController {
    
    @AuraEnabled(cacheable=true)
    public static List<Case> getAllCases(String subject){
        List<Case> caseList = new List<Case>();
        String key = '%'+subject+'%';
        try {
            caseList = [SELECT Id,Subject,Description,CaseNumber,Status,Origin,Priority
            FROM Case WHERE Subject LIKE: key ];
        }catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
        return caseList;
    }
}