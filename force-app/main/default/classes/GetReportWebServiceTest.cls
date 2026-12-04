/******************************************************************************
Date: 02/20/2024
Developer: Vitthal M
@description : To Test DSC_GetReportWebService
Limitations: None
Test Class: DSC_GetReportWebServiceTest
***************************************************************************************
Date       Developer     Update History Tag          Description 
***************************************************************************************
02/20/2024  vitthal M                                 Initial Draft
*****************************************************************************/
@isTest
private class GetReportWebServiceTest {
    private static final boolean isBooleantrue = true;
    
    /*******************************************************************
	@description : Method is used to test the report export functionality with success response code
	The reason why SeeAllData made as true here , is to execute logic of csv formation using report data and 
	give visibility to query the report from test method
	********************************************************************/
    @isTest(SeeAllData='true')
    static void testGetReport() {
        //DSC APIM Integration
        List<User> userList = createUsers();
        System.runAs(userList[0]){
            RestRequest req = new RestRequest();
            RestResponse res = new RestResponse();
            
            req.requestURI = '/services/apexrest/api/getReport/FCR Report for SQM';
            req.httpMethod = 'GET';
            
            RestContext.request = req;
            RestContext.response = res;
            
            Test.startTest();
            GetCSVReportWebService.getReportDetails();
            Test.stopTest();
            Integer responseCode = RestContext.response.statusCode;
            System.assertEquals(200, responseCode);
        }
    }
    
    /*******************************************************************
	@description : Method is used to test Not Found service error handling
	********************************************************************/
    @isTest
    static void testNotFoundServicePart() {
        List<User> userList = createUsers();
        System.runAs(userList[0]){
            RestRequest req = new RestRequest();
            RestResponse res = new RestResponse();
            
            req.requestURI = '/services/apexrest/api/getReport/FCR Reports for SQM';
            req.httpMethod = 'GET';
            RestContext.request = req;
            RestContext.response = res;
            
            Test.startTest();
            GetCSVReportWebService.getReportDetails();
            Test.stopTest();
            Integer responseCode = RestContext.response.statusCode;
            System.assertEquals(404, responseCode);   
        }
    }
    
    /*******************************************************************
	@description : Method is used to test Empty report name  error handling
	********************************************************************/
    @isTest
    static void testEmptyReportErrorHandling() {
        List<User> userList = createUsers();
        System.runAs(userList[0]){
            RestRequest req = new RestRequest();
            RestResponse res = new RestResponse();
            
            req.requestURI = '/services/apexrest/api/getReport/';
            req.httpMethod = 'GET';
            RestContext.request = req;
            RestContext.response = res;
            
            Test.startTest();
            GetCSVReportWebService.getReportDetails();
            Test.stopTest();
            Integer responseCode = RestContext.response.statusCode;
            System.assertEquals(404, responseCode);   
        }
    }
    
    /*******************************************************************
	@description : Method is used to test unexpected  error handling scenario
	********************************************************************/
    @isTest
    static void testUnexpectedError() {
        setupLogConfig();
        List<User> userList = createUsers();
        System.runAs(userList[0]){
            RestRequest req = new RestRequest();
            RestResponse res = new RestResponse();
            
            req.requestURI = '/services/apexrest/api/getReport/FCR Reports for SQM';
            req.httpMethod = 'GET';
            //RestContext.request = req;
            RestContext.response = res;
            
            Test.startTest();
            GetCSVReportWebService.getReportDetails();
            Test.stopTest();
            Integer responseCode = RestContext.response.statusCode;
            System.assertEquals(500, responseCode);   
        }
    }
    
    /*******************************************************************
	@description : Method is used to test users
    @return : List<User>
	********************************************************************/
    static List<User> createUsers(){
      //  DSC_TestDataFactory.createTestUsers('Integration - Custom','Integration Service','User1',1,true);
        List<User> userList = [Select Id FROM User WHERE FirstName IN ('Integration Service') LIMIT 1];
        //List<User> userList = [Select Id FROM User WHERE FirstName IN ('Web Service') LIMIT 1];
        UserRole role = [SELECT Id FROM UserRole WHERE DeveloperName = 'DSC_Contact_Center_Director' LIMIT 1];
        userList[0].UserRoleId = role.Id;
        userList[0].isActive = true;
        update userList[0];
        Id permissionSetGroupId = [Select Id FROM PermissionSetGroup WHERE DeveloperName = 'DSC_Integration_Incoming_PSG' LIMIT 1].Id;
        Test.calculatePermissionSetGroup(permissionSetGroupId);
       // DSC_TestDataFactory.createTestPermissionSetGroupAssignment(permissionSetGroupId,userList,isBooleanTrue);
        return userList;
    }
    /********************************************************************
     * @description : Setup LogCongif                                                                                             
    *********************************************************************/    
     static void setupLogConfig(){
       // PE_TestDataFactory.createLogConfigCSRecord(1,isBooleanTrue,null);
    }
}