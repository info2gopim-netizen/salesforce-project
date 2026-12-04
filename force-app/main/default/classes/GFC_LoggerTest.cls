/**************************************************************************************
 * @author:		Raghav Vaidya 
 * @date:		03/30/2022
 * @description: Test Class for GFC_Logger
 * 
 * 									Modification Log
 * ------------------------------------------------------------------------------------
 * Developer			Date			Description
 * ------------------------------------------------------------------------------------
 *Sudipto Mukherjee		03/30/2022		Added logExceptionTest and logTransactionTest
 **************************************************************************************/
/* [Ravi: 6/24 Codescan Update]:logFlowFaultTest Method: checks SystemLog entries in GFC_SystemLogs__c Object*/
@isTest
public class GFC_LoggerTest {
    @isTest
    static void logFlowFaultTest(){
        List<String> errorList = new List<String>();
        errorList.add('Test Error for Test Class');
        GFC_Logger.logFlowFault(errorList);
        List<GFC_SystemLog__c> systemLogs = new List<GFC_SystemLog__c>();
        for(GFC_SystemLog__c slog : [SELECT Id, GFC_Message__c FROM GFC_SystemLog__c WHERE Id!=NULL]){
        	if(slog.GFC_Message__c.contains('Test Error for Test Class')){
            	systemLogs.add(slog);
                break;
            }
        }
        System.assertEquals(systemLogs.get(0).GFC_Message__c, errorList.get(0),'Log List Should not be empty');
    }
    /**
* @description       : Log Exception
* @group             : 
* @last modified on  : 04-07-2022
**/
    @isTest
    static void logExceptionTest(){
        try{
            Integer dummyCounter = Integer.valueOf('test');
            System.assert(dummyCounter!=NULL,true);
        } catch(Exception ex){
            GFC_Logger.logException(ex, 'Test Class Execution', null, 'All');
        }
    }
  /**************************************************************************************************
  * @Author      : PwC
  * @description : Test Method for API call
  * @Revision(s) : [Date] - [Change Reference] - [Changed By] - [Description]
  ***************************************************************************************************/
    @isTest
    static void logTransactionTest(){
        HttpRequest req = new HttpRequest();
        HttpResponse resp = new HttpResponse();
        GFC_Logger.logApiTransaction(req, resp, 'Test Class Execution', 'dummySourceId', 'All');
        GFC_SystemLog__c gfcSys = [SELECT Id, GFC_ExceptionLine__c, GFC_SourceId__c, GFC_Endpoint__c 
                                   FROM GFC_SystemLog__c 
                                   WHERE GFC_SourceId__c = 'dummySourceId' LIMIT 1];
        System.assert(gfcSys.GFC_SourceId__c == 'dummySourceId',true);
    }
}