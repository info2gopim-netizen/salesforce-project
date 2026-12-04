public with sharing class LazyLoadingController {

    @AuraEnabled(cacheable=true)
    public static List<Account> getAccounts(Integer limitSize, Integer offset){
        List<Account> accountList = [SELECT Id,Name,Rating, Phone, BillingCity, BillingCountry
                                     FROM Account
                                     ORDER BY CreatedDate
                                     LIMIT :limitSize
                                     OFFSET :offset
                                     ];
        return accountList;
    }

    @AuraEnabled
    public static List<Account> getAccountListOffset(Integer rows , Integer offset ) {
        return [
            SELECT
            Id, Name, Phone, BillingCity, BillingCountry
            FROM Account
            WHERE (BillingCountry!=NULL OR BillingCity!=NULL)
            ORDER BY CreatedDate
            LIMIT :rows
            OFFSET :offset
        ];
    }
}