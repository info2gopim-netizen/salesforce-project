public class FlowBuilderAccountAction {
    
    @InvocableMethod(label='Delete related Opportunities' description='Delete related opportunities for the given record id' category='Account')
    public static void deleteOpportunities(List<String> ids) {
        List<String> listAcctIds = new List<String>();
        List<Opportunity> listOpptnty = [SELECT Id,Name FROM Opportunity WHERE AccountId =: ids];
        System.debug('listOpptnty'+ listOpptnty);
        delete listOpptnty;
    }
       
   
}