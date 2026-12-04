/***************************************************************************************************
@author        Capgemini : Amit Kumar
@date          15-Dec-2021
@description   This is a helper class used by the Case object trigger.
@group         TriggerHelper
@revision(s)    22 Aug 2024: Added additional documentation and fixed method implementations.
*******************************************************************************************************/
public with sharing class GlUt_CaseHandler extends GlUt_TriggerHandlerBase {
    
    // Variable declaration
    private static final String CLASS_NAME = 'GlUt_CaseHandler';
    private static final String DEBUG = '[' + CLASS_NAME + '] ';
    private static final String CLOSED = 'Closed';
    // End variable declaration
    
    /**********************************************************************************************
    @author        Capgemini: Amit Kumar
    @date          15-Dec-2021
    @param         GlUt_TriggerHandlerObj inputParam
    @description   This method is used to invoke methods based on trigger context.
    **********************************************************************************************/
    public override void MainEntry(GlUt_TriggerHandlerObj inputParam) {
        try {
            if (inputParam.IsInsert && inputParam.IsBefore) {
                // Handle logic for before insert if needed
            }
            if (inputParam.IsInsert && inputParam.IsAfter) {
               // handleAfterInsert(inputParam);
            }
            if (inputParam.IsUpdate && inputParam.IsBefore) {
               // beforeUpdateHandler(inputParam);
            }
            if (inputParam.IsUpdate && inputParam.IsAfter) {
                 handleAfterUpdate(inputParam);
            }
            if (inputParam.IsDelete && inputParam.IsBefore) {
                // Handle logic for before delete if needed
            }
            if (inputParam.IsDelete && inputParam.IsAfter) {
                // Handle logic for after delete if needed
            }
        } catch (Exception ex) {
            //GlUt_Logger.logException(ex);
        } finally {
            // Reset the active function to null to indicate the end of trigger processing
            GlUt_CentralDispatcher.activeFunction = null;
        }
    }
    
     /**************************************************************************************************************
     * @author         Igor Gustas
     * @date           22 Dec 2021
     * @param          GlUt_TriggerHandlerObj inputParam
     * @description
     **************************************************************************************************************/
    private static void beforeUpdateHandler(GlUt_TriggerHandlerObj inputParam) {
        Case[] oldCaseList = inputParam.oldlist;
        Case[] newCaseList = inputParam.newlist;
        Map<ID, Case> oldCaseMap = (Map<ID, Case>) inputParam.oldmap;
        Map<ID, Case> newCaseMap = (Map<ID, Case>) inputParam.newmap;

        DateTime currentDateTime = System.now();

    //    Map<Id, Case> caseWithStatusUpdatedMap = caseWithStatusChanged(oldCaseList, newCaseList, oldCaseMap, newCaseMap);

     //   List<CaseMilestone> caseMilestoneToUpdate = completeCaseMilestone(caseWithStatusUpdatedMap, currentDateTime);

     
    }
  /******************************************************************************
    @author         Ravi Kumar
    @date           22 Aug 2024
    @param          Map<Id, Case> oldMap, List<Case> newCases
    @description    Handles the logic for after update case records.
    *******************************************************************************/
    public void handleAfterUpdate(GlUt_TriggerHandlerObj inputParam) {
      
        Case[] newCaseList = inputParam.newlist;
        Map<ID, Case> oldCaseMap = (Map<ID, Case>) inputParam.oldmap;
        Set<Id> caseIdsToProcess = new Set<Id>();
        for (Case cs : newCaseList) {
            if ((cs.Status == 'New' || cs.Status == 'In Progress') && cs.Origin != oldCaseMap.get(cs.Id).Origin) {
                    caseIdsToProcess.add(cs.Id);
                }
        }
        
        if (!caseIdsToProcess.isEmpty()) {
               System.debug('handleAfterUpdate '+ caseIdsToProcess);
        }
    }
   
}