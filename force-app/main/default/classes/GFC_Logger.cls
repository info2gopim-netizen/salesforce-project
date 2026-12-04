/**************************************************************************************************
* @Author		: Sudipto Mukherjee
* @Date			: 25/03/2022
* @description	: Logs an exception occured during apex and flow execution. Also logs
* 				  API transactions.
* @Revision(s)	: 09/08/2022 - Sudipto Mukherjee - Enhacements to the choose limits to log
***************************************************************************************************/
public without sharing class GFC_Logger{
    
    /**************************************************************************************************
	* @Author		: PwC
	* @Date			: 25/03/2022
	* @description	: Method to logFlowFault
	* @param		: flowfault
	* @Revision(s)	: [Date] - [Change Reference] - [Changed By] - [Description]   
	***************************************************************************************************/
   @InvocableMethod(label='Log the Flow Fault')
    public static void logFlowFault(List<String> flowfault){
        if(flowFault.size() > 0){
            logException(flowfault.get(0), 'Flow Execution Fault', null, 'All');
        }
    }
    
    /**************************************************************************************************
	* @Author		: PwC
	* @Date			: 25/03/2022
	* @description	: Method to logException
	* @param		: exStr
	* @param		: functionality
    * @param        : notes
    * @param        : limitsToLog
	* @Revision(s)	: [Date] - [Change Reference] - [Changed By] - [Description]   
	***************************************************************************************************/
    public static void logException(string exStr, String functionality, String notes, String limitsToLog){
        HCC_CustomException ex = new HCC_CustomException(exStr);
        logException(ex, functionality, notes, limitsToLog);
    }

	/**************************************************************************************************
	* @Author		: PwC
	* @Date			: 25/03/2022
	* @description	: Method to logException
	* @param		: ex
	* @param		: functionality
    * @param        : notes
    * @param        : limitsToLog
	* @return		: LogWrapper
	* @Revision(s)	: [Date] - [Change Reference] - [Changed By] - [Description]   
	***************************************************************************************************/    
    public static LogWrapper logException(Exception ex, String functionality, String notes, String limitsToLog){
        GFC_SystemLog__c logInstance = new GFC_SystemLog__c(
            GFC_StackTrace__c = ex.getStackTraceString(),
            GFC_Limits__c = getLimits(limitsToLog),
            GFC_Message__c = ex.getMessage(),
            RecordTypeId = Schema.SObjectType.GFC_SystemLog__c.getRecordTypeInfosByDeveloperName().get('GFC_Exception').getRecordTypeId(),
            GFC_ExceptionLine__c = ex.getLineNumber(),
            GFC_ExceptionType__c = ex.getTypeName(),
            GFC_ExecutingUser__c = UserInfo.getUserId(),
            GFC_Functionality__c = functionality,
            GFC_Notes__c = notes
        );
        return log(logInstance);
    }
    
    /**************************************************************************************************
	* @Author		: PwC
	* @Date			: 25/03/2022
	* @description	: Method to logApiTransaction
	* @param		: req
	* @param		: resp
	* @param 		: functionality
	* @param		: sourceId
    * @param        : limitsToLog
    * @return       : LogWrapper
	* @Revision(s)	: [Date] - [Change Reference] - [Changed By] - [Description]   
	***************************************************************************************************/
    public static LogWrapper logApiTransaction(HttpRequest req, HttpResponse resp, String functionality, String sourceId, String limitsToLog) {
        GFC_SystemLog__c logInstance = new GFC_SystemLog__c(
            RecordTypeId = Schema.SObjectType.GFC_SystemLog__c.getRecordTypeInfosByDeveloperName().get('GFC_API_Transaction').getRecordTypeId(),
            GFC_Functionality__c = functionality,
            GFC_Endpoint__c = req.getEndpoint(),
            GFC_RequestBody__c = req.getBody(),
            GFC_ResponseBody__c = resp.getBody(),
            GFC_ResponseCode__c = resp.getStatusCode(),
            GFC_ResponseStatus__c = resp.getStatus(),
            GFC_SourceId__c = sourceId,
            GFC_ExecutingUser__c = UserInfo.getUserId(),
            GFC_Limits__c = getLimits(limitsToLog),
            GFC_Transaction_GUID__c = req.getHeader('globalMessageId')
            
        );
        LogWrapper returnData = log(logInstance);
        return returnData;
    }
    
    /**************************************************************************************************
	* @Author		: PwC
	* @Date			: 25/03/2022
	* @description	: Method to log
	* @param		: logInstance
	* @return		: LogWrapper
	* @Revision(s)	: [Date] - [Change Reference] - [Changed By] - [Description]   
	***************************************************************************************************/
    private static LogWrapper log(GFC_SystemLog__c logInstance) {
        if(Schema.sObjectType.GFC_SystemLog__c.isCreateable()){
            insert logInstance;
        }
        logInstance = [SELECT Name FROM GFC_SystemLog__c WHERE Id =: logInstance.Id WITH SECURITY_ENFORCED];
        return new LogWrapper(logInstance);
    }
    
    
    
    /**************************************************************************************************
	* @Author		: PwC
	* @Date			: 25/03/2022
	* @description	: Method to get limit 
    * @param		: limitsToLog: Comma separate list of limits to log.
    *                 Possible values include: 'Queries','DMLRows','QueryRows','HeapSize',
    *                 'AggregateQueries','Callouts','CpuTime','DMLStatements',      'EmailInvocations',
    *                 'FutureCalls','QueryLocatorRows','All'
	* @return		: string
	* @Revision(s)	: [Date] - [Change Reference] - [Changed By] - [Description]   
	***************************************************************************************************/
    private static string getLimits(String limitsToLog){    
        String limitString = '';   
        List<String> limitsToLogList = limitsToLog.split(',');
        for(String eachLimit : limitsToLogList){
            switch on eachLimit {
                when 'Queries' {
                    limitString += 'Query Limits: '+ Limits.getQueries() + '/' + Limits.getLimitQueries() +'\n';
                }	
                when 'DMLRows' {
                    limitString += 'DML Rows Limits: '+Limits.getDMLRows()+'/' + Limits.getLimitDMLRows()+'\n';
                }
                when 'HeapSize' {
                    limitString += 'Heap Size Limits: '+Limits.getHeapSize()+'/' +Limits.getLimitHeapSize()+'\n';
                }
                when 'QueryRows' {
                    limitString += 'Query Return Limits: '+Limits.getQueryRows()+'/' + Limits.getLimitQueryRows()+'\n';
                }
                when 'AggregateQueries' {
                    limitString += 'Aggregate Queries: '+Limits.getAggregateQueries()+'/' + Limits.getLimitAggregateQueries()+'\n';
                }
                when 'Callouts' {
                    limitString += 'Callouts: '+Limits.getCallouts()+'/' +Limits.getLimitCallouts()+'\n';
                }
                when 'CpuTime' {
                    limitString += 'CPU Time: '+Limits.getCpuTime()+'/' +Limits.getLimitCpuTime()+'\n';
                }
                when 'DMLStatements' {
                    limitString += 'DML Statements: '+Limits.getDMLStatements()+'/' +Limits.getLimitDMLStatements()+'\n';
                }
                when 'EmailInvocations' {
                    limitString += 'Email Invocations: '+Limits.getEmailInvocations()+'/' +Limits.getLimitEmailInvocations()+'\n';
                }
                when 'FutureCalls' {
                    limitString += 'Future Calls: '+Limits.getFutureCalls()+'/' +Limits.getLimitFutureCalls()+'\n';
                }
                when 'QueryLocatorRows' {
                    limitString += 'Query Locator Rows: '+Limits.getQueryLocatorRows() +'/'+Limits.getLimitQueryLocatorRows()+'\n';
                }
                when else {
                    limitString += 'Query Limits: '+ Limits.getQueries() + '/' + Limits.getLimitQueries() +'\n' +
                    'DML Rows Limits: '+Limits.getDMLRows()+'/' + Limits.getLimitDMLRows()+'\n' +
                    'Heap Size Limits: '+Limits.getHeapSize()+'/' +Limits.getLimitHeapSize()+'\n' +
                    'Query Return Limits: '+Limits.getQueryRows()+'/' + Limits.getLimitQueryRows()+'\n' +
                    'Aggregate Queries: '+Limits.getAggregateQueries()+'/' + Limits.getLimitAggregateQueries() +'\n' +
                    'Callouts: '+Limits.getCallouts()+'/' +Limits.getLimitCallouts() +'\n' +
                    'CPU Time: '+Limits.getCpuTime()+'/' +Limits.getLimitCpuTime() +'\n' +
                    'DML Statements: '+Limits.getDMLStatements()+'/' +Limits.getLimitDMLStatements() +'\n' +
                    'Email Invocations: '+Limits.getEmailInvocations()+'/' +Limits.getLimitEmailInvocations() +'\n' +
                    'Future Calls: '+Limits.getFutureCalls()+'/' +Limits.getLimitFutureCalls() +'\n' +
                    'Query Locator Rows: '+Limits.getQueryLocatorRows() +'/'+Limits.getLimitQueryLocatorRows();
                }
            }
        }
        return limitstring;
    }
    
  	/**************************************************************************************************
	* @Author		: PwC
	* @Date			: 25/03/2022
	* @description	: class for wrapper 
	* @Revision(s)	: [Date] - [Change Reference] - [Changed By] - [Description]   
	***************************************************************************************************/
    public with sharing class LogWrapper{
        @AuraEnabled public GFC_SystemLog__c logData;
        @AuraEnabled public Boolean isAccessible;
        
        LogWrapper(GFC_SystemLog__c logDataX){
            this.logData = logDataX;
            this.isAccessible = Schema.sObjectType.GFC_SystemLog__c.fields.Name.isAccessible();
        }
    }
}