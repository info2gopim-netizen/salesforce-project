public with sharing class DataTableController {
    @AuraEnabled(cacheable=true)
    public static List<Contact> getContactsList(){
        List<Contact> contactsList = new List<Contact>();
        try {
            contactsList = [SELECT Id,Name,FirstName,LastName,Phone,Email,Title,AccountId,Account.Name,Birthdate,PhotoUrl
            FROM Contact WHERE Account.Name!=null LIMIT 5];
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
        return contactsList;
    }

    @AuraEnabled(cacheable=true)
    public static List<Account> getAccountList(){
        List<Account> accountList = new List<Account>();
        try {
            accountList = [SELECT Id, Name, Description, ShippingStreet, ShippingCity, 
                            ShippingPostalCode, ShippingCountry,
                            ShippingState FROM Account 
                            WHERE ShippingStreet != null
                            LIMIT 10];
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
        return accountList;
    }

    @AuraEnabled(cacheable=true)
    public static List<Contact> findContacts(String searchKey) {
        if (String.isBlank(searchKey)) {
            return new List<Contact>();
        }
    String key = '%' + searchKey + '%';
    return [SELECT Id, Name, Title, Phone, Email FROM Contact WHERE Name LIKE :key LIMIT 10];
    }

     //Display the Contacts based on AccountId the help of event in LWc
     @AuraEnabled(cacheable=true)
     public static List<Account> retrieveAccountRecords(){
         List<Account> accList = [Select Id, Name, Phone, Industry, Description From Account Where Phone != null limit 6];
         return accList;
     }
  
  
     @AuraEnabled(cacheable=true)
     public static List<Contact> retrieveContactRecords(string accId){
       List<Contact> conObj = new  List<Contact>();
       List<Contact> conList = [Select Id, FirstName, LastName, Email, Phone, AccountId From Contact Where AccountId=:accId];
       for(Contact con:conList){
         conObj.add(con);
       }
       return conObj;
     }
}