public class WithAndWithoutSharingDemo {
    
    // Without sharing
    public without sharing class AccountControllerWithoutSharing {
        
        // Method to fetch all accounts without applying sharing rules
        public  List<Account> getAllAccounts() {
            return [SELECT Id, Name,Industry FROM Account WHERE Industry != NULL LIMIT 5];
        }
        
    }
    
    // With sharing
    public with sharing class AccountControllerWithSharing {
        
        // Method to fetch all accounts with sharing rules applied
        public  List<Account> getAllAccounts() {
           return [SELECT Id, Name,Industry FROM Account WHERE Industry != NULL LIMIT 5];
        }
        
    }
    
}