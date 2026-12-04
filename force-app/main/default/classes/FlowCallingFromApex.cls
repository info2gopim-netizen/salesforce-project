public class FlowCallingFromApex {
    
    //Auto Launched Flow Name : Auto_Launched_No_Trigger
    public static void callAutoLaunchedFlow(){
        
        Opportunity oppRecord = [SELECT Id FROM Opportunity LIMIT 1];
        // Prepare the Flow variables
        Map<String, Object> paramsMap = new Map<String, Object>();
        paramsMap.put('recordId', oppRecord.Id);
        
        // Instantiate and start the Flow
        Flow.Interview.Auto_Launched_No_Trigger fetchOppStage = new Flow.Interview.Auto_Launched_No_Trigger(paramsMap);
        
        fetchOppStage.start();
        String oppStage = (String)fetchOppStage.getVariableValue('stageName');
        System.debug( 'Flow Response '+ oppStage );
        
    }
    
     @InvocableMethod(label='Update Account Revenue' description='Update Account Revenue' category='Opportunity')
    public static List<decimal> updateAccountRevenue(List<Id> ids) {
        //Fetch Opportunity Details
        List<Opportunity> listOpptnts = [SELECT Id,AccountId,Amount FROM Opportunity WHERE Id=:ids[0]];
        //Fetching Account Information related to Opportunity
        List<Account> accList = [SELECT Id,AnnualRevenue FROM Account WHERE Id =: listOpptnts[0].AccountId];
        List<decimal> annualRevenue = new LIst<Decimal>();
        accList[0].AnnualRevenue = accList[0].AnnualRevenue + listOpptnts[0].Amount;
        update accList;
        annualRevenue.add(accList[0].AnnualRevenue);
        return annualRevenue;
    }
    
}