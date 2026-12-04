public class OpportunityExtensionController {
    Opportunity opportunityObj;
    
    public OpportunityExtensionController(ApexPages.StandardController controller)
    {
        opportunityObj = (Opportunity)controller.getRecord();
    }
    
    public PageReference save()
    {
       // System.debug('opportunityObj'+ opportunityObj.Seminar_ID__c);
        update opportunityObj;
        return null;
    }
    
}