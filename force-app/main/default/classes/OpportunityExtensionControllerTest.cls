@isTest 
public class OpportunityExtensionControllerTest {
    static testMethod void testMethod1()
    {
        
        Account acc=new Account(Name='TestMethod');
        insert acc;
        
        Opportunity opp=new Opportunity(Name='TestCaseGMOpp',StageName='Prospecting',CloseDate=system.today());
        insert opp;
        
        Test.StartTest();
               
        PageReference pageRef = Page.OpportunityPageWithImage;
        pageRef.getParameters().put('id', String.valueOf(opp.Id));
        Test.setCurrentPage(pageRef);
        ApexPages.StandardController sc = new ApexPages.StandardController(opp);
        OpportunityExtensionController opptnyExt = new OpportunityExtensionController(sc);
        opptnyExt.save();
        
        Test.StopTest();
        
    }
}