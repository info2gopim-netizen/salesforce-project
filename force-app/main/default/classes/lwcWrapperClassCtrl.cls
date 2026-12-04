public with sharing class lwcWrapperClassCtrl {

   @AuraEnabled(cacheable=true)
   public static List<WrapperClass> getRelatedOpptntyData(){

    List<WrapperClass> listWrappers = new List<WrapperClass>();
    try {
        for (Opportunity opptObj : [SELECT Id,Account.Name,Account.Type,AccountId,Name,StageName,CreatedDate FROM Opportunity WHERE AccountId <> NULL LIMIT 5]) {
            WrapperClass wrapObj = new WrapperClass();
            wrapObj.Id = opptObj.Id;
            wrapObj.AccountName = String.valueOf(opptObj.Account.Name);
            wrapObj.Name = opptObj.Name;
            wrapObj.StageName = opptObj.StageName;
            wrapObj.CreatedDate = opptObj.CreatedDate;
            wrapObj.AccountType = String.valueOf(opptObj.Account.Type);
            listWrappers.add(wrapObj);
        }
        
    } catch (Exception e) {
        throw new AuraHandledException(e.getMessage());
    }
    return listWrappers;
   }

   public class WrapperClass
   {
      @AuraEnabled
      public String Id;
       @AuraEnabled
       public String Name;
       @AuraEnabled
       public String AccountName;
       @AuraEnabled
       public String StageName;
       @AuraEnabled
       public Datetime CreatedDate;
       @AuraEnabled
       public String LeadSource;
       @AuraEnabled
       public String AccountType;

   }
}