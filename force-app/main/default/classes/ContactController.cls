public with sharing class ContactController {
    @AuraEnabled
    public static List<Contact> searchImperativeContactList(String accountName){
        if (String.isBlank(accountName)) {
             return new List<Contact>();
         }
         String key = '%' + accountName + '%';
         return [SELECT Id, Name, Email,FirstName,LastName,Phone FROM Contact WHERE Account.Name LIKE : key];
    }
     @AuraEnabled(cacheable=true)
     public static List<Contact> getContactsBasedOnAccountName(String accountName){
        if (String.isBlank(accountName)) {
             return new List<Contact>();
         }
         String key = '%' + accountName + '%';
         return [SELECT Id, Name, Email,FirstName,LastName,Phone FROM Contact WHERE Account.Name LIKE : key];
    }

    @AuraEnabled(cacheable=true)
    public static List<Contact> serachContactDetails(String firstName){
     List<Contact> listSearchResults = new List<Contact>();
     try {
          if (String.isBlank(firstName)) {
               return new List<Contact>();
           } else {
               String key = '%' + firstName + '%';
               listSearchResults = [SELECT Id, Name, Email,FirstName,LastName,Phone FROM Contact WHERE FirstName LIKE : key];          
           }  
     } catch (Exception exp) {
          throw new AuraHandledException(exp.getMessage());
     }
      return listSearchResults;
   }

    @AuraEnabled(cacheable=true)
    public static List<Contact> getContacts(){
     List<Contact> listCons = new List<Contact>();
     try {
          listCons = [SELECT Id, Name, Email,FirstName,LastName,Phone FROM Contact LIMIT 20];
     } catch (Exception e) {
          throw new AuraHandledException(e.getMessage());
     }

         return listCons;
   }

  
}