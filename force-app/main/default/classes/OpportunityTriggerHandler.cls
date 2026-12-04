/*This class is for Opportunity Trigger Handler*/
public class OpportunityTriggerHandler {
    
    /*I have 2 custom objects Parent__c and Child__c. Which is having look-up relationship. How to calculate COUNT, SUM, MIN, MAX using trigger*/
    public static void rollupSummaryDemoUsingTrigger(List<Opportunity> listOpps){
        
        List<Account> acctsToUpdate = new List<Account>();
        Set<Id> setAcctIds = new Set<Id>();
        
        //Adding list of account ids to set
        for(Opportunity ops: listOpps){
            
            setAcctIds.add(ops.AccountId);
        }
        
        if(!setAcctIds.isEmpty()){
            
            Map<Id,Account> acctsMap = new Map<Id,Account>([SELECT Id,Total_Opportunity_Amount__c FROM Account WHERE Id IN:setAcctIds]);
            List<AggregateResult> oppResults = [SELECT AccountId,SUM(Amount) sumOfOpptAmt FROM Opportunity WHERE AccountId IN:setAcctIds GROUP BY AccountId];
            
            for(AggregateResult ar: oppResults){
                
                Id acctId = (Id)ar.get('AccountId');
                Account acctObj = acctsMap.get(acctId);
                acctObj.Total_Opportunity_Amount__c = (Double)ar.get('sumOfOpptAmt');
                acctsToUpdate.add(acctObj);
            }
        }
        
        try{
            if(!acctsToUpdate.isEmpty()){
                update acctsToUpdate;   
            }
        }
        catch(Exception e){
            System.debug('Exception has been occured>>'+e.getMessage());
        }
        
    }
    
    public static void RollupSummaryOnOppsToAccountMethod2(List<Opportunity> listOps){
        
        List<Account> listToUpdateAcct = new List<Account>();
        Set<Id> uniqacctIds = new Set<Id>();
        
        if(listOps.size() > 0){
            for(Opportunity oppts: listOps){
                if(oppts.AccountId != null){
                    uniqacctIds.add(oppts.AccountId);
                }
                
            }
            for(Account accts:[SELECT Id,Total_Opportunity_Amount__c,(SELECT Id,Amount FROM Opportunities) FROM Account WHERE ID IN:uniqacctIds]){
                Double totalOppsAmt = 0;
                if(accts.Opportunities.size() > 0){
                    for(Opportunity oppts: accts.Opportunities){
                        totalOppsAmt = totalOppsAmt + (oppts.Amount !=null ? oppts.Amount : 0);
                    } 
                }
                accts.Total_Opportunity_Amount__c = totalOppsAmt;
                listToUpdateAcct.add(accts);
            }
        }
        try{
            if(listToUpdateAcct.size() > 0){
                update listToUpdateAcct;
            }
        }
        catch(Exception ex){
            System.debug('Error occured due to '+ ex.getMessage());
        }
        
        
    }
    
}