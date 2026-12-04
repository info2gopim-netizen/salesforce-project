/**
* @author             :   
* @ClassName          :   
* @date               :   04/08/2021
* @description        :   This is Apex Test class for Renown_CPQ_CommunityTableController
* @RevisionHistory    :
* @Version          Date              Changes made
* 1.0               April 13 2020       Initial version
*/
@isTest
private class CommunityTableControllerTest {

   /*  static testMethod void test(){

        Renown_CPQ_communityQuoteFilterConfig__c expectedFilter = new Renown_CPQ_communityQuoteFilterConfig__c(Name = 'my-applications',Renown_CPQ_ObjectName__c='Contract',Renown_CPQ_RecordTypes__c='Individual,Medicare',Renown_CPQ_PageAPIName__c='my-applications',Renown_CPQ_DisplayOrder__c ='1',Renown_CPQ_Label__c ='test');
        List<Renown_CPQ_communityQuoteFilterConfig__c> expectedFilters = new List<Renown_CPQ_communityQuoteFilterConfig__c>();
        Renown_CPQ_CommunityQuoteViewConfig__c expectedView = new Renown_CPQ_CommunityQuoteViewConfig__c(Name = 'Action',Renown_CPQ_PageAPIName__c='my-quotes');
        List<Renown_CPQ_CommunityQuoteViewConfig__c> expectedViews = new List<Renown_CPQ_CommunityQuoteViewConfig__c>();
        expectedFilters.add(expectedFilter);
        expectedViews.add(expectedView);

       List<sObject> expectedAccounts = Renown_CPQ_TestUtils.createTestAccountRecords(false, 1, 'Medicare');

        //Create SGQuote
        vlocity_ins__OmniScript__c omniSGQuote = new vlocity_ins__OmniScript__c(vlocity_ins__Type__c = 'SGQuote',vlocity_ins__SubType__c = 'Quoting',vlocity_ins__Language__c = 'English');
        insert omniSGQuote;
        vlocity_ins__OmniScriptInstance__c omniInstanceSGQuote = new vlocity_ins__OmniScriptInstance__c(vlocity_ins__ObjectId__c = '0Q07c000000POr1CAG',vlocity_ins__OmniScriptId__c = omniSGQuote.Id);

        //Create IFPEnrollment
        vlocity_ins__OmniScript__c omniIFPEnrollment = new vlocity_ins__OmniScript__c(vlocity_ins__Type__c = 'IFPEnrollment',vlocity_ins__SubType__c = 'Application',vlocity_ins__Language__c = 'English');
        insert omniIFPEnrollment;
        vlocity_ins__OmniScriptInstance__c omniInstanceIFPEnrollment = new vlocity_ins__OmniScriptInstance__c(vlocity_ins__ObjectId__c = '0Q07c000000POr2CAG',vlocity_ins__OmniScriptId__c = omniIFPEnrollment.Id); 

        //Create SGRenewals
        vlocity_ins__OmniScript__c omniSGRenewals = new vlocity_ins__OmniScript__c(vlocity_ins__Type__c = 'SGRenewals',vlocity_ins__SubType__c = 'Quoting',vlocity_ins__Language__c = 'English');
        insert omniSGRenewals;
        vlocity_ins__OmniScriptInstance__c omniInstanceSGRenewals = new vlocity_ins__OmniScriptInstance__c(vlocity_ins__ObjectId__c = '0Q07c000000POr3CAG',vlocity_ins__OmniScriptId__c = omniSGRenewals.Id); 

        //Create SGEnrollment
        vlocity_ins__OmniScript__c omniSGEnrollment = new vlocity_ins__OmniScript__c(vlocity_ins__Type__c = 'SGEnrollment',vlocity_ins__SubType__c = 'Application',vlocity_ins__Language__c = 'English');
        insert omniSGEnrollment;
        vlocity_ins__OmniScriptInstance__c omniInstanceSGEnrollment = new vlocity_ins__OmniScriptInstance__c(vlocity_ins__ObjectId__c = '0Q07c000000POr4CAG',vlocity_ins__OmniScriptId__c = omniSGEnrollment.Id); 

        //Create SCPEnrollment
        vlocity_ins__OmniScript__c omniSCPEnrollment = new vlocity_ins__OmniScript__c(vlocity_ins__Type__c = 'SCPEnrollment',vlocity_ins__SubType__c = 'Application',vlocity_ins__Language__c = 'English');
        insert omniSCPEnrollment;
        vlocity_ins__OmniScriptInstance__c omniInstanceSCPEnrollment = new vlocity_ins__OmniScriptInstance__c(vlocity_ins__ObjectId__c = '0Q07c000000POr5CAG',vlocity_ins__OmniScriptId__c = omniSCPEnrollment.Id); 

        //Create RenewalsIFPEnrollment
        vlocity_ins__OmniScript__c omniRenewalsIFPEnrollment = new vlocity_ins__OmniScript__c(vlocity_ins__Type__c = 'RenewalsIFPEnrollment',vlocity_ins__SubType__c = 'Application',vlocity_ins__Language__c = 'English');
        insert omniRenewalsIFPEnrollment;
        vlocity_ins__OmniScriptInstance__c omniInstanceRenewalsIFPEnrollment = new vlocity_ins__OmniScriptInstance__c(vlocity_ins__ObjectId__c = '0Q07c000000POr6CAG',vlocity_ins__OmniScriptId__c = omniRenewalsIFPEnrollment.Id); 

        //Create RenewalsSCPEnrollment
        vlocity_ins__OmniScript__c omniRenewalsSCPEnrollment = new vlocity_ins__OmniScript__c(vlocity_ins__Type__c = 'RenewalsSCPEnrollment',vlocity_ins__SubType__c = 'Application',vlocity_ins__Language__c = 'English');
        insert omniRenewalsSCPEnrollment;
        vlocity_ins__OmniScriptInstance__c omniInstanceRenewalsSCPEnrollment = new vlocity_ins__OmniScriptInstance__c(vlocity_ins__ObjectId__c = '0Q07c000000POr7CAG',vlocity_ins__OmniScriptId__c = omniRenewalsSCPEnrollment.Id); 
        
        List<vlocity_ins__OmniScriptInstance__c> omniInstanceList = new List<vlocity_ins__OmniScriptInstance__c>();
        omniInstanceList.add(omniInstanceSGQuote);
        omniInstanceList.add(omniInstanceIFPEnrollment);
        omniInstanceList.add(omniInstanceSGRenewals);
        omniInstanceList.add(omniInstanceSGEnrollment);
        omniInstanceList.add(omniInstanceSCPEnrollment);
        omniInstanceList.add(omniInstanceRenewalsIFPEnrollment);
        omniInstanceList.add(omniInstanceRenewalsSCPEnrollment);
        
        Map<String, String> expectedOS = new Map<String, String>();

        Map<String, String> expectedRT = new Map<String, String>();
        //expectedRT.put('Individual','Renown_CPQ_Individual');
        expectedRT.put('Medicare','Renown_CPQ_Medicare');
        String[] recordTypes = new List<String>(); 
        recordTypes.add('Individual');
        recordTypes.add('Medicare');
        String[] objectNames = new List<String>();
        objectNames.add('Contract');
        Map<String, String> resultRT = Renown_CPQ_CommunityTableController.getRecordTypes(recordTypes,objectNames);

        Test.startTest();
        insert expectedFilters;
        insert expectedViews;
        insert expectedAccounts;
        insert omniInstanceList;
        Test.stopTest();
        List<Renown_CPQ_communityQuoteFilterConfig__c> resultFilters = Renown_CPQ_CommunityTableController.getFilters('my-applications');
        List<Renown_CPQ_CommunityQuoteViewConfig__c> resultViews = Renown_CPQ_CommunityTableController.getColumns('my-quotes');
        String[] fields = new List<String>();
        fields.add('Name');
        List<sObject> resultObject = Renown_CPQ_CommunityTableController.getSObject('Account','no',fields);
        for(vlocity_ins__OmniScriptInstance__c OMI: omniInstanceList)
        {
            expectedOS.put('0Q07c000000POr6CAG','small-group-quote?vlocity_ins__target=c:SGQuoteQuotingEnglish&c__layout=newport&c__instanceId='+OMI.Id);
        }
        
        String[] objectIds = new List<String>();
        objectIds.add('0Q07c000000POr1CAG');
        objectIds.add('0Q07c000000POr2CAG');
        objectIds.add('0Q07c000000POr3CAG');
        objectIds.add('0Q07c000000POr4CAG');
        objectIds.add('0Q07c000000POr5CAG');
        objectIds.add('0Q07c000000POr6CAG');
        objectIds.add('0Q07c000000POr7CAG');
        Map<String,String> resultOS = Renown_CPQ_CommunityTableController.getSavedOmniscripts(objectIds);
        System.assertEquals(expectedFilters[0].Name,resultFilters[0].Name);
        System.assertEquals(expectedRT,resultRT);
        System.assertEquals(expectedViews[0].Name,resultViews[0].Name);
        System.debug(expectedOS);
        System.debug(resultOS);
        System.assertEquals(resultOS.values().size() == 7, true);
        System.debug(expectedAccounts);
        System.debug(resultObject);
        //System.assertEquals(expectedAccounts[0],resultObject[0]);
        
    } 

    @IsTest
    static void methodWithExeptions(){
        List<Renown_CPQ_communityQuoteFilterConfig__c> resultFilters = Renown_CPQ_CommunityTableController.getFilters('my-applications');
        List<Renown_CPQ_CommunityQuoteViewConfig__c> resultViews = Renown_CPQ_CommunityTableController.getColumns('Name');
    }

    @isTest
    static void getRecordTypesExceptionTest(){
        try {
            Map<String, String> resultObject = Renown_CPQ_CommunityTableController.getRecordTypes(null, null);
        } catch (AuraHandledException e) {
            System.assert(e.getMessage() != '', true);
        }
    }

    @isTest
    static void getSObjectFilterNoTest(){

        String[] fields = new List<String>();
        fields.add('Name');
        String objectName = 'Account';
        String filters = 'no';

        Test.startTest();
            Renown_CPQ_CommunityTableController.getSObject(objectName, filters, fields);
        Test.stopTest();
    }

    @isTest
    static void getSObjectExceptionTest(){

        String[] fields = new List<String>();
        fields.add('Name');
        String objectName = 'exception';
        String filters = 'yes';

        try {
            List<sObject> resultObject = Renown_CPQ_CommunityTableController.getSObject(objectName, filters, fields);
        } catch (AuraHandledException e) {
            System.assert(e.getMessage() != '', true);
        }
    }

    @isTest
    static void getSavedOmniscriptsExceptionTest(){
        try {
            Map<String,String> resultOS = Renown_CPQ_CommunityTableController.getSavedOmniscripts(null);
        } catch (AuraHandledException e) {
            System.assert(e.getMessage() != '', true);
        }
    } */

}