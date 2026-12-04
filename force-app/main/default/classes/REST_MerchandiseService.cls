/** This class is used to expose as a REST service to out side org 
Annotation	Action	Details
@HttpGet	Read	Reads or retrieves records.
@HttpPost	Create	Creates records.
@HttpDelete	Delete	Deletes records.
@HttpPut	Upsert	Typically used to update existing records or create records.
@HttpPatch	Update	Typically used to update fields in existing records.*/

@RestResource(urlMapping='/MerchandiseDetails/*')

global with sharing class REST_MerchandiseService {
    
    /* URI:  /services/apexrest/MerchandiseDetails/a0F0o00001NKW0iEAH*/
    @HttpGet
    global static Merchandise__c getMerchandiseDetailsById(){
        
        Merchandise__c merchrslt = null;
        RestRequest wsreq = RestContext.request;
        String merchId = wsreq.requestURI.substring(wsreq.requestURI.lastIndexOf('/')+1);
        
        if(merchId != null){
            try{
                merchrslt = [SELECT Name,price__c,Quantity__c FROM Merchandise__c WHERE ID =:merchId ];
            }
            catch(Exception ex){
                System.debug('Error Occurred in method getMerchandiseDetailsById'+ ex.getMessage());
            }
            
        }        
        return merchrslt;
    }
    
    /** Tested from Workbench Response  
* URI:   /services/apexrest/MerchandiseDetails/
* Reqeust Body: {"name":"RestTest","quantity":"12","price":"23.45"}
* Response: \"Record Has been Inserted succesfully please find MerchandiseId:a0F0o00001NKW1IEAX\""
*/
    
    @HttpPost
    global static String createMerchandiseRecord(String name,Integer quantity,Double price){
        
        String responseDetails;
        
        if(name != null && quantity !=null && price !=null){
            
            try{            
                Merchandise__c merchObj = new Merchandise__c(Name=name,Quantity__c=quantity,Price__c=price);
                insert merchObj;
                responseDetails = 'Record Has been Inserted succesfully please find MerchandiseId:' + (String) merchObj.Id;
            }
            catch(Exception ex){
                responseDetails = 'Record insertion failed due to :'+ex.getMessage();
            }
            
        }
        else{
            responseDetails = 'Required field information is missing.';
        }
        return  System.JSON.serializePretty(responseDetails);
    }
    
    /*This will behave like a Upsert operation.If AccountId is existed then it will behave like a Upsert else it will create a new reqcord
* Request body for update: {"mercID":"a0F0o00001NKW1SEAX","name":"UpsertTest","quantity":"12","price":"12.34"} 
Request body for insert : {"name":"UpsertTest1","quantity":"12","price":"12.34"}*/
    
    @HttpPut
    global static String createOrUpdateMerchandiseRecord(String mercID,String name,Integer quantity,Double price){
        
        String responseDetails;            
        try{            
            Merchandise__c merchObj = new Merchandise__c(ID=mercID,Name=name,Quantity__c=quantity,Price__c=price);
            upsert merchObj;
            responseDetails = 'Record Has been upserted succesfully please find MerchandiseId:' + (String) merchObj.Id;
        }
        catch(Exception ex){
            responseDetails = 'Record update or insert failed due to :'+ex.getMessage();
        }
        
        return  responseDetails;
    }
    
    
    /* URI:  /services/apexrest/MerchandiseDetails/a0F0o00001NKW0iEAH*/
    @HttpDelete
    global static String deleteMerchandiseRecordById(){
        String responseDetails;
        RestRequest wsreq = RestContext.request;
        String merchId = wsreq.requestURI.substring(wsreq.requestURI.lastIndexOf('/')+1);
        
        if(merchId != null){
            try{
                Merchandise__c merchrslt = [SELECT Name,price__c,Quantity__c FROM Merchandise__c WHERE ID =:merchId ];
                delete merchrslt;
                responseDetails = 'Succesfully deleted record with the id: '+ merchId;
            }
            catch(Exception ex){
                responseDetails = 'Error Occurred during deletion of record==> '+ ex.getMessage();
            }
            
        }        
        return responseDetails;
    }
    
    /*  PATCH method to update record fields
* URI:   /services/apexrest/MerchandiseDetails/a0F0o00001NKW1N
* Reqeust Body:{"name":"RestTest","quantity__c":"12","price__c":"23.45"}*/
    
    @HttpPatch
    global static String updateMerchandiseRecord(){
        
        String responseDetails;
        RestRequest wsreq = RestContext.request;
        String merchId = wsreq.requestURI.substring(wsreq.requestURI.lastIndexOf('/')+1);
        
        if(merchId !=null){
            try{
                Merchandise__c updRecd = [SELECT ID FROM Merchandise__c WHERE ID =: merchId];
                system.debug('wsreq:' + wsreq);
                Map<String,Object> paramsreqBodyMap = (Map<String,Object>)JSON.deserializeUntyped(wsreq.requestBody.toString());
                system.debug('params:' + paramsreqBodyMap);
                for(String fieldName : paramsreqBodyMap.keySet()){
                    if(fieldName == 'quantity__c'){
                        System.debug('paramsreqBodyMap.get(fieldName)'+ paramsreqBodyMap.get(fieldName));
                        updRecd.put(fieldName, Integer.valueOf(paramsreqBodyMap.get(fieldName)));
                    }else if(fieldName == 'price__c'){
                        updRecd.put(fieldName,Double.valueOf(paramsreqBodyMap.get(fieldName)));
                    }else{
                        updRecd.put(fieldName,paramsreqBodyMap.get(fieldName));
                    }
                }
                update updRecd;
                responseDetails = 'Succesfully updated record with the id: '+ merchId;
            }
            catch(Exception ex){
                responseDetails = 'Error Occurred while updating of record'+ ex.getMessage();
            }
        }
        return responseDetails;
    }
    
    /** Sample request body 
* RestRequest:[headers={Accept=application/json, Accept-Encoding=gzip, CipherSuite=ECDHE-RSA-AES256-GCM-SHA384 TLSv1.2 443, 
* Content-Type=application/json; charset=UTF-8, Host=gmlwc-dev-ed.my.salesforce.com, User-Agent=Workbench/48.0.0,
*  X-PrettyPrint=true, X-Salesforce-SIP=35.168.189.83}, httpMethod=PATCH, params={}, remoteAddress=35.168.189.83,
*  requestBody=Blob[51], requestURI=/MerchandiseDetails/a0F0o00001NKW1N, resourcePath=/services/apexrest/MerchandiseDetails/*]*/
    
}