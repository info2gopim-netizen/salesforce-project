/******************************************************************************
	   @Date : 02/20/2024
  @Author : 
    @description : To expose the rest resource to export the report results of FCR for SQM REPORT
                   It handles 200,404,500 HTTP RESPONSE CODES
Limitations: This custom rest resource supports to query only 2000 rows of report (which is standard limitation)
 Test Class: DSC_GetReportWebServiceTest
***************************************************************************************
 Date       Developer     Update History Tag          Description 
***************************************************************************************
02/20/2024                                  Initial Draft
*****************************************************************************/
@RestResource(urlMapping='/api/getReport/*')
global with sharing class GetCSVReportWebService
{   
    private static final String REPLACE_PARAM = '%20';
    private static final String DATE_FORMAT = 'yyyy-MM-dd hh:mm:ss a';
    private static final String NOT_FOUND_ERRMSG = 'Report not found';
    private static final String EMPTY_ERRMSG = 'Report name can not be empty';
    private static final String UNEXP_ERRMSG = 'Unexpected error';
    private static final String CONTENT_DISSTR = 'attachment;filename=';
    /**
     * @description : GET RESOURCE 
     */
    @HttpGet
    /******************************************************************
     * @Author  Vitthal M
     * @Date  21/02/2024
     * @param 
     * @description  GET Rest resource exposed which will export the report details of report (tabular reports)
     *  Response with body of type csv/text and also response with json when any  error occurs
    ********************************************************************/  
    global static void getReportDetails() {
        //Request and response context initialization
        RestResponse response = RestContext.response;
        try{
        RestRequest request = RestContext.request;
        
        //Fetching the  report  name from request URL
        String reportName = request.requestURI.substring(request.requestURI.lastIndexOf('/')+1);
        reportName = reportName.trim();
        //Check if report name is empty or not
        if(String.isNotBlank(reportName)==true){
            //Replacing with spaces for param taken from URL
            String formattedReport = reportName.replace(REPLACE_PARAM,' ');
                //QUERY TO GET REPORT ID BASED ON REPORT NAME
                List <Report> reportList = [SELECT Id,DeveloperName FROM Report WHERE 
                                            Name =:formattedReport LIMIT 1];//FCR Report for SQM
                if(reportList.size() > 0){
                    String reportId = (String)reportList.get(0).get('Id');
                   
                    String csvDATA = convertDatatoCSV(reportId);
                    
                    Blob csvBlob = Blob.valueOf(csvDATA);

                    //File name formation starts
                    String contentDis = formatFileName(formattedReport);
                
                    //File name formation ends
                    //Adding headers to make reponse body in csv format
                    response.addHeader('Content-Type','text/csv');
                    response.addHeader('Content-Disposition',contentDis);
                    response.responseBody = csvBlob;
                    response.statusCode = 200;
                    
                    
                } else{
                    //This is added in the reponse when there report with name being sent
                    DSC_ReportErrorResponse resError = new DSC_ReportErrorResponse();
                    resError.Message = NOT_FOUND_ERRMSG;
                    resError.Success = false;
                    response.responseBody = Blob.valueOf(JSON.serializePretty(resError));
                    response.statusCode = 404;
                }
            
        } else{
            //This is handles when report name parameter is empty in url
            DSC_ReportErrorResponse resError = new DSC_ReportErrorResponse();
            resError.Message = EMPTY_ERRMSG;
            resError.Success = false;
            response.responseBody = Blob.valueOf(JSON.serializePretty(resError));
            response.statusCode = 404; 
        }
    } catch(Exception excep){
        //This is added to handle if any unexpected error happens 
        DSC_ReportErrorResponse resError = new DSC_ReportErrorResponse();
        resError.Message = UNEXP_ERRMSG + '-' + excep.getMessage();
        resError.Success = false;
        response.responseBody = Blob.valueOf(JSON.serializePretty(resError));
        response.statusCode = 500; 
    
        
    }
    
    }
    
    /*******************************************************************
     * @Author : Vitthal M
     * @description : Method is used to convert the report data to string data in the form of CSV 
     * @param  reportId
     * @return : Returns CSV formatted string 
    ********************************************************************/
    public static String convertDatatoCSV(String reportId){
            // Run a report with report Id and include details as true
            Reports.reportResults results = Reports.ReportManager.runReport(reportId, true);
            
            //Get the report metadata to retrieve the columns
            Reports.ReportExtendedMetadata reportMetaData =(Reports.ReportExtendedMetadata)results.getReportExtendedMetadata();
           
            Map<String,Reports.DetailColumn> reportColumnMap = new Map<String,Reports.DetailColumn>();
            //Gets the report columns
            reportColumnMap = reportMetaData.getDetailColumnInfo();
            //Initialization of variables requried to prepare CSV Body
            String ReportHeader='';
            String csvBodyString='';
            String csvDataBody='';
           
            List<String> headerList = new List<String>();
            //For loop to loop over the report columns
            for(Reports.DetailColumn eachCol:reportColumnMap.values()){
                headerList.add(eachCol.getLabel());
            }
            //Header label concatenation using comma and ending new line 
            ReportHeader = String.join(headerList,',') + '\n';
            
            
            //csv body preparation starts
            //Gets the report data which is tabular report 
            Reports.ReportFactWithDetails factDetails =(Reports.ReportFactWithDetails)results.getFactMap().get('T!T');
            Integer Rowlength = factDetails.getRows().size();
            
            //Loops over the each row of reports Max : 2000(Standard limitation)
            for(Integer eachInd=0; eachInd< Rowlength; eachInd++){
                //Each row 
                Reports.ReportDetailRow detailRow = factDetails.getRows()[eachInd];

                Integer eachRowValLength = detailRow.getDataCells().size();
                //Loops over the each column
                for(Integer rowl=0;rowl < eachRowValLength; rowl++){
                
                   
                    if(rowl < eachRowValLength - 1){
                        //Each row will have multiple columns 
                        String valLab = detailRow.getDataCells()[rowl].getLabel();
                        
                        String formatString = valLab.escapeCsv();
                        
                        
                        csvDataBody += formatString + ',';
                    } else if(rowl==eachRowValLength-1){
                        String valLab = detailRow.getDataCells()[rowl].getLabel();
                        
                        String formatString = valLab.escapeCsv();
                        
                        csvDataBody += formatString + '\n';
                    }
                }
            }
            
            csvBodyString = ReportHeader + csvDataBody;
            return csvBodyString; 
        
    }
    /*******************************************************************
     * @Author : Vitthal M
     * @description : Method is used to prepare CSV file name 
     * @param  formatReport
     * @return : Returns fileName of with content disposition value
    ********************************************************************/
    private static String formatFileName(String formatReport){
        Datetime myDT = System.now();
        String myDate = myDT.format(DATE_FORMAT);
                    
        List<String> splitList = new List<String>();
        splitList = myDate.split(' ');
        String formatDate = splitList[0] + '-' +  splitList[1].replace(':','-') + '-' + splitList[2];
        String contentDis = CONTENT_DISSTR + formatReport.replace(' ','-') + '-' + formatDate + '.csv';
        return contentDis;
    }
    
    
    /**
     * @description : Class used to prepare the error response json
     */
    public class DSC_ReportErrorResponse {
        /**
        * @description : Property used to set error message
        */
        public String Message { get; set; }
        /**
        * @description : Property used to set success status
        */
        public Boolean Success { get; set; }
    }
    
}