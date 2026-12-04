public with sharing class DataController {
    @AuraEnabled
    public static List<Account> getAccounts() {
        try {
            return [SELECT Id, Name, Phone, Industry FROM Account LIMIT 10];
        } catch (Exception e) {
            throw new AuraHandledException('Error fetching Accounts: ' + e.getMessage());
        }
    }

    @AuraEnabled
    public static List<Contact> getContacts() {
        try {
            return [SELECT Id, Name, Email, Phone FROM Contact LIMIT 10];
        } catch (Exception e) {
            throw new AuraHandledException('Error fetching Contacts: ' + e.getMessage());
        }
    }
}