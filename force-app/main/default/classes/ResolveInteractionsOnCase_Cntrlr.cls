//===========================================================================
//       Date: 10/08/2023
//  Developer: Poonam D
//    Purpose: Resolve Interaction logic logic
//Limitations: N/A
//===========================================================================
//                       
// Date       Developer   Update History Tag       Description
//===========================================================================
// 10/08/2023 Poonam D       T001               Resolve Interaction logic
//
//===========================================================================
public with sharing class ResolveInteractionsOnCase_Cntrlr {
@TestVisible
private static boolean isTestException = false;
@TestVisible
private ResolveInteractionsOnCase_Cntrlr() { }
private static final Map<String,String> csNbrNtsMap = new Map<String,String>(); 

/*******************************************************************
Purpose:  Get all interaction associated with current case 
            on which current case is the last opened case                                                    
Parameters: caseId - Current person Case Id
Returns: Wrapper - CaseData                                              
********************************************************************/
@AuraEnabled
public static CaseData  getAllInteractionOnCase(String caseId){
    try {
        List<Map<String,String>> casesIntrctnlstofMap = new List<Map<String,String>>();
        CaseData caseDataWrap = new CaseData();
        Boolean isPopupToBeDisplayed = false;
        List<Case>    intrctnList  = [SELECT Id,CaseNumber FROM Case WHERE RecordType.Name = 'Enquiry Process' LIMIT 2];
            
        if(intrctnList.size() > 0) {  
            for(Case eachInt : intrctnList){           
                    Map<String,String> intIdNameMap = new Map<String,String>();                  
                    String baseUrl =  URL.getSalesforceBaseUrl().toExternalForm() + '/'+eachInt.Id;   
                    intIdNameMap.put('intrctnUrl', baseUrl);
                    intIdNameMap.put('name',eachInt.CaseNumber);
                    intIdNameMap.put('id',eachInt.Id);                            
                    isPopupToBeDisplayed = true;
                    casesIntrctnlstofMap.add(intIdNameMap);                        					         
            }
        }
        //setting up values into wrapper variables
        caseDataWrap.caseIntrctnlstofMap = casesIntrctnlstofMap;
        caseDataWrap.isPopupDisplayed = isPopupToBeDisplayed;
        return caseDataWrap;            
    } catch(Exception ex){
        
        throw ex;
    }
}

/*******************************************************************
Purpose:  To update Interaction as Resolved                                                   
Parameters: intrctnToResolve - All InteractionIds to resolve 
Returns: Void                                            
********************************************************************/
@AuraEnabled    
public static void updateInteractnToResolved(String intrctnToResolve){
    try{
        List<String> IdsList = new List<String>();
        List<Case> intUpdateList = new List<Case>();
        List<Case> intrctnList = new List<Case>();
        if(String.isNotEmpty(intrctnToResolve)){
            List<object> objList = (List<object>)JSON.deserializeUntyped(intrctnToResolve);                
            for(object ob : objList){
                IdsList.add(String.valueOf(ob));
            }
        }
        //to get all the interaction which was displayed on the modal popup
        if(IdsList.size() > 0){
            intrctnList = [SELECT Id,Status,Reason FROM Case WHERE ID IN:IdsList];
        }
        if(intrctnList.size() > 0 ){
            for(Case eachInt : intrctnList){
                eachInt.Status = 'Closed';
				eachInt.Reason = 'Feedback';
                intUpdateList.add(eachInt);
            }
        }
        update intUpdateList;
    }catch(Exception ex){
        
        throw ex;
    }
}


/***********************************************************************************
Purpose:  Wrapper Classe - To store Case, Interaction Deatils                                              
Parameters: None
Returns: None                                           
**************************************************************************************/
public class CaseData{
    @AuraEnabled public List<Map<String,String>> caseIntrctnlstofMap;   
    @AuraEnabled public Boolean isPopupDisplayed;
}
}