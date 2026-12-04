public class AccountDetails {

    public static void getAccountDetailsByAccountId(String sAccoutId){
    
    Account acctObj = [SELECT Id,Name FROM Account WHERE ID=:sAccoutId]; 
    }
    @AuraEnabled(cacheable=true)
    public static List<Account> fetchAccounts(){
    try {
    //Qyery 10 accounts
    List<Account> accList = [SELECT Id, Name, BillingState,Rating,Website, Phone, Industry, Type from Account LIMIT 10];
    //return list of accounts
    return accList;
    } catch (Exception e) {
    throw new AuraHandledException(e.getMessage());
    }
    }
    
    @AuraEnabled(cacheable=true)
    public static List<Account> getAccountDetails(){
        try {
            return [SELECT Id, Name, Rating, Type FROM Account LIMIT 10];
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }

    @AuraEnabled(cacheable=true)
    public static List<Contact> getContactDetails(){
        try {
            return [SELECT Id, Name, AccountId,Email,LeadSource,MobilePhone,Phone FROM Contact LIMIT 10];
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }

    @AuraEnabled(cacheable=true)
    public static List<Account> getAccountDetailsByRating(String accRating){
        try {
            return [SELECT Id, Name, Rating, Type FROM Account WHERE Rating=:accRating
                    WITH SECURITY_ENFORCED LIMIT 10];
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }

    @AuraEnabled
    public static List<Account> getAccountDetailsByRatingDemo(String accRating){
        try {
            return [SELECT Id, Name, Rating, Type FROM Account WHERE Rating=:accRating
                    WITH SECURITY_ENFORCED LIMIT 10];
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }
    
    }