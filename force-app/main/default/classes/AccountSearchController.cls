public with sharing class AccountSearchController {
    @AuraEnabled(cacheable=true)
    public static List<Account> searchAccounts(String accountName, String accountType, String industry) {
        // Construct dynamic SOQL query
        String query = 'SELECT Id, Name, Type, Industry FROM Account WHERE Name LIKE :nameFilter';
        
        if (!String.isBlank(accountType)) {
            query += ' AND Type = :accountType';
        }
        if (!String.isBlank(industry)) {
            query += ' AND Industry = :industry';
        }
        
        String nameFilter = '%' + accountName + '%';
        return Database.query(query);
    }
}