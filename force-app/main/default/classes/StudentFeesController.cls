public with sharing class StudentFeesController {
     public Id studentId {get;set;}
    public List<Student__c> getFeesDetails(){
        return [select id, Firstname__c, DOB__c from Student__c where Id =: studentId];
    }
}