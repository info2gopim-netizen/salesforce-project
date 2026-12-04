@isTest
public class TestDataFactory {
    
    
    public static User createUser(String name, String profileName) {
        return new User(
            Alias = 'test',
            CommunityNickname = 'User10213482215',
            Email = 'Test@test.com',
            EmailEncodingKey = 'UTF-8',
            FirstName = 'Test',
            IsActive = true,
            LastName = name,
            LanguageLocaleKey = 'en_US',
            LocaleSidKey = 'en_GB',
            ProfileId = [SELECT Id FROM Profile WHERE Name = :profileName]
            .Id,
            TimeZoneSidKey = 'Europe/London',
            Username = name.replace(' ', '') + '@test.com'
        );
    }
    
   public static Account createPersonAccount() {

        Account personAccount = new Account();
    
        // For person accounts, we can not update the Name field. Instead, we have to update the FirstName and LastName individually.
        personAccount.Name = 'Fred';
     //
        /*
        Account accountobj = TestDataFactory.createPersonAccount();
        accountobj.BillingStreet = '123 Fake St';
        accountobj.BillingCity = 'Springfield';
        accountobj.BillingState = 'VT';
        accountobj.BillingCountry = 'US';
        accountobj.Phone = '123'; 
insert accountobj */
     //            personAccount.LastName = 'Smith';
        //personAccount.PersonEmail = 'test@test.com';
      //  personAccount.RecordType = RecordTypeId = SObjectType.Account.getRecordTypeInfosByDeveloperName().get('PersonAccount').getRecordTypeId();
        return personAccount;
    }
    public static Knowledge__kav createknowledge() {
        return new Knowledge__kav(Title = 'Air France Test', UrlName = 'Air-France-Test');
    }
    public static ContentVersion createContentVersion(ContentVersion contentVersion) {
        // Create a test file
        Blob testBlob=Blob.valueOf('Unit Test File Body');
        contentVersion.title = 'test ContentDocumentLink trigger';      
        contentVersion.PathOnClient ='test'; 
        contentVersion.VersionData =testBlob;          
        return contentVersion;
    }
    public static ContentDocumentLink createContentDocumentLink(Case caseRecord,Id contentDocumentId) {
        // Create a link to the Case record
        ContentDocumentLink contentlink= new ContentDocumentLink();
        contentlink.LinkedEntityId = caseRecord.Id; 
        contentlink.ContentDocumentId=contentDocumentId;
        contentlink.Visibility = 'AllUsers'; 
        return contentlink;
    }
    public static List<Account> createAccounts(Integer numAccts)
    {
        List<Account> acctsList = new List<Account>();
        Account acctObj = null;
        
        for(Integer i=0;i<numAccts;i++)
        {
            acctObj = new Account();
            acctObj.Name = 'TestAccountName'+i; 
            acctObj.AccountNumber = '89808909090';
            acctsList.add(acctObj);
            
        }
        insert acctsList;
        return acctsList;
    }
    
    public static List<Contact> createcontacts(Integer numCons)
    {
        List<Contact> consList = new List<Contact>();
        Contact consObj = null;
        
        for(Integer i=0;i<numCons;i++)
        {
            consObj = new Contact();
            consObj.FirstName = 'Gopi'+i; 
            consObj.LastName = 'Test';
            consObj.Phone = '54668888';
            consList.add(consObj);
            
        }
        insert consList;
        return consList;
    }
    
    public static List<Opportunity> createOpportunities(Integer numopps)
    {
        List<Opportunity> oppsList = new List<Opportunity>();
        Opportunity oppsObj = null;
        
        for(Integer i=0;i<numopps;i++)
        {
            oppsObj = new Opportunity();
            oppsObj.Name = 'MyOpportunity'+i; 
            oppsObj.Amount = 223;
            oppsObj.StageName = 'Closed Won';
            oppsObj.CloseDate = System.today();
            oppsList.add(oppsObj);
            
        }
        insert oppsList;
        return oppsList;
    }
    
    public static List<Asset> createAssets(Integer numAssts,Account acct)
    {
        List<Asset> asstList = new List<Asset>();
        Asset asstObj = null;
        for(Integer j=0;j<numAssts;j++)
        {
            asstObj = new Asset(Name='TestAsset'+j,Status='Shipped',AccountId=acct.Id);
            asstList.add(asstObj);
        }
        
        insert asstList;
        return asstList; 
    }
    
    public static User createUser(String profile){
        User u;
        try{
            Profile p = [SELECT Id FROM Profile WHERE Name = :profile];
            u = new User(Alias = 'testu', Email='testuser@superhijitus.com',
                         EmailEncodingKey='UTF-8', LastName='Testing', LanguageLocaleKey='en_US',
                         LocaleSidKey='es_AR', ProfileId = p.Id,
                         TimeZoneSidKey='America/Argentina/Buenos_Aires', UserName='standarduser@superhijitus.com');
            insert u;
        }
        catch(Exception e){
            System.debug('error: ' + e.getMessage());
            System.debug('errorStackTrace: '+ e.getStackTraceString());
        }
        
        return u;
    }
    
    public static String createService(){
        
        Product2 service = new Product2(Name='Internet', Family='Service Plan');
        insert service;
        return service.Id;
    }
    
    
    public static List<Case> createCases(Integer cant, String accountId, String assetId, String subject, String status){
        List<Case> cases = new List<Case>();
        
        for(Integer x = 0; x<cant; x++){
            Case cse = new Case( Subject='subject'+x,AccountId = accountId,AssetId = assetId,Status = status);
            cases.add(cse);
        }
        
        insert cases;
        return cases;
    }
    
    public static List<Campaign> createCampaigns(Integer numCampaigns){
        List<Campaign> campaignList = new List<Campaign>();
        for(Integer i = 0; i < numCampaigns ; i++) {
            Campaign cp = new Campaign(Name = 'Test Campaign ' + i, Type = 'Desarrollo',
                                       StartDate = Date.today());
            campaignList.add(cp);
        }
        
        return campaignList;
    }
    
    /**
*Method that can be used to call the values ​​of the selection lists an example of how to use it:
*List<SObject> lstPicklist = TestDataFactory.Picklist('Hogar',Account.SegmentLevel1__c);
* */
    public static String valPicklist(String strValue,SObjectField strObjectFiel)
    {
        String strValuePick;
        DescribeFieldResult describe = strObjectFiel.getDescribe();
        List<PicklistEntry> availableValues = describe.getPicklistValues();
        for(integer i = 0; i < availableValues.size(); i++)
        {
            if(strValue == availableValues[i].getLabel())
            {
                strValuePick = availableValues[i].getLabel();
            }
        }
        return strValuePick;
    }
    
    
}