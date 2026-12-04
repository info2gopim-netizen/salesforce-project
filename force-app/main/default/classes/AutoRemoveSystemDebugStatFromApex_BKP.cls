/************************************************************************************
* Class Name        :   AutoRemoveSystemDebugStatFromApex_BKP
* Usage             :   This class is used to identify the number of system.debug statemenets in the Apex Class and automatically remove from the Apex Code
* Author            :   Gopi Marri
* Last Modified By  :   
* Version           :   1.0
* Methods           :   removeDebuStatementsByClassName()

*************************************************************************************/
public with sharing class AutoRemoveSystemDebugStatFromApex_BKP {
    
    public AutoRemoveSystemDebugStatFromApex_BKP(){} //Default constructory initialization.
    private static String containerId = null;
    private static String responseApexClassId = null;
    private static String apexMemberId = null;
    
    private static String queryStringVal = 'System.debug';
    
    /************************************************************************************
* Method Name       :   removeDebuStatementsByClassName
* Usage             :   This method is used to remove the debug statements for specified input class name, Then it will call the Tooling
API to update the ApexClass object.s MetadataContainer with ApexClassMember to retrieve and update the class, and 
ContainerAsyncRequest to compile and deploy the changes to the server. 
* Author            :   Gopi Marri
* Last Modified By  :  
* Version           :   1.0
* Params            :   String inputClassName

*************************************************************************************/
    @AuraEnabled
    public static String removeDebuStatementsByClassName(String inputClassName) {
        
        String sProcessResult = 'Success!!';
        try {
            
            //Write a query to get the list of debug statements
            List<List<SObject>> searchResultList = [FIND :queryStringVal IN ALL FIELDS RETURNING ApexTrigger(id, name, body), ApexClass(id, name, body)];
            //ApexPage(id, name, namespaceprefix, markup), ApexComponent(id, name, namespaceprefix, markup)
            List<ApexClass> classDetailsList = (List<ApexClass>)searchResultList[1];
            
            //Loop Each Apex Class record
            for(ApexClass classObj: classDetailsList) {
                
                if( classObj.Name == inputClassName) {
                    
                    String classBody = classObj.body;
                    // System.debug('original classBody***'+ classBody);
                    System.debug('Debug statements count*** '+ classBody.countMatches('System.debug'));
                    
                    List<String> lines = classBody.split('\n');
                    List<String> removeDebugStatBody = new List<String>();
                    
                    for (Integer i = 0; i < lines.size(); i++) {
                        
                        String linevar = lines[i];                            
                        if(linevar.containsIgnoreCase('System.debug')) {
                            
                            // System.debug('Line Number ' + (i + 1) + ' '+ linevar); //Getting all debug statements with line by line
                            // lines.remove((i + 1));
                            //system.debug(lines.replaceAll('\n','').replaceAll('\r','') );
                        } else {
                            
                            // System.debug(linevar);
                            //Adding class body withoud system.debug statements
                            removeDebugStatBody.add( linevar );
                        }
                        
                    }
                    //String updateclassBody = String.join( removeDebugStatBody, '  ' );  //\\n ... \\n\\r ... \\r\\n
                    String updateclassBody = String.join( removeDebugStatBody, ' \\r\\n ' );  //If I enable this one I am getting tooling API error wiht the error message as Bad Request
                    System.debug('updateclassBody: '+updateclassBody);
                    
                    //Calling createMetadataContainer method to get the ContainerId
                    containerId =  createMetadataContainer(inputClassName);
                    //String updateclassBody = 'public class DebugTestTest { static{ System.debug(\'I am from static block\'); Integer danger = 12; } Integer danger = 12; }';
                    if(containerId != null) {
                         createApexClassMember(containerId, classObj.Id,  updateclassBody);  
                    }   
                }
            }            
        }
        
        catch(Exception exMsg) {
            sProcessResult = 'Error Details: '+ exMsg.getMessage();
        }
        
        return sProcessResult;   
    }  
    
    
    /************************************************************************************
* Method Name       :   createMetadataContainer
* Usage             :   To update an Apex Class using Tooling API MetadataContainer with ApexClassMember to retrieve and update the class, and ContainerAsyncRequest to compile and deploy the changes to the server.
* Author            :   Gopi Marri
* Last Modified By  :  
* Version           :   1.0
* Params            :   String inputClassName

*************************************************************************************/
    
    private static String createMetadataContainer(String sClassName ) {
        
        try {
            Http httpObj = new Http();
            HttpRequest req = new HttpRequest();
            req.setHeader('Authorization', 'OAuth ' + UserInfo.getSessionId());        
            req.setHeader('Content-Type', 'application/json');
            req.setHeader('Authorization', 'Bearer ' + UserInfo.getSessionId());
            req.setEndpoint(url.getOrgDomainUrl().toExternalForm() +'/services/data/v48.0/tooling/sobjects/MetadataContainer');
            req.setMethod('POST');
            req.setBody('{"Name":"'+sClassName+'"}');
            HttpResponse resp = httpObj.send(req);
            System.debug('resp***'+ resp);
            if (resp.getStatusCode() == 201 ) {  
                Map<String,Object> rmp = (Map<String,Object>)JSON.deserializeuntyped(resp.getBody());
                containerId = (String)rmp.get('id');// used to save containerId
                //String classBody = 'public class MetaContainerClassTest4 {  Integer danger = 12;}';
                System.debug('containerId***'+ containerId);
            } 
            else {  
                throw new CalloutException(resp.getBody());  
            }   
            
        }
        catch(Exception ex) {
            System.debug('Exception from createMetadataContainer***'+ ex.getMessage());
            throw ex; 
        }
        return containerId;     
    }
    
    
    /************************************************************************************
* Method Name       :   createApexClassMember
* Usage             :   ApexClassMember which is used to hold ApexClassMember.After this we need to create ApexClassMember object if we want to update.
Note: ApexClassMember require 3 parameters:
ContentEntityId : Id of apex class which you want to update.
MetadataContainerId : Its an Metadata Container Id which we had already created. (see above)
Body : In this parameter pass full body of class as string which is updated.
* Author            :   Gopi Marri
* Last Modified By  :  
* Version           :   1.0
* Params            :   mid: MetadaContainserId , axid: apexclass Id classBody: Apex class body (updated)

*************************************************************************************/
    
    private static void createApexClassMember(String mid, String axid, String classBody) {
        
        try{
            Http httpObj = new Http();
            HttpRequest req = new HttpRequest();
            req.setHeader('Content-Type', 'application/json');
            req.setHeader('Authorization', 'OAuth ' + UserInfo.getSessionId()); 
            req.setEndpoint(url.getOrgDomainUrl().toExternalForm() +'/services/data/v48.0/tooling/sobjects/ApexClassMember');
            req.setMethod('POST');
            req.setHeader('Authorization', 'Bearer ' + UserInfo.getSessionId());
            req.setBody('{"MetadataContainerId" : "'+mid+'", "ContentEntityId" : "'+axid+'", "Body": "'+classbody+'"}');
            System.debug('{"MetadataContainerId" : "'+mid+'", "ContentEntityId" : "'+axid+'", "Body": "'+classbody+'"}');
            HttpResponse resp = httpObj.send(req);
            System.debug('createApexClassMember resp***'+ resp);
            if (resp.getStatusCode() == 201 ) {  
                Map<String,Object> rmp = (Map<String,Object>)JSON.deserializeuntyped(resp.getBody());
                apexMemberId = (String)rmp.get('id');// used to save containerId
                System.debug('apexMemberId** '+ apexMemberId);
                createContainerAsyncRequest(containerId);
            } 
            else {  
                throw new CalloutException(resp.getBody());  
            }     
        } 
        catch(Exception ex) {
            System.debug('Exception from createApexClassMember***'+ ex.getMessage());
            throw ex; 
        }
    }
    
    
    /************************************************************************************
* Method Name       :   createContainerAsyncRequest
* Usage             :   To update a class ContainerAsyncRequest object is used. It compile and deploy the code and provide status of code.
Note: ContainerAsyncRequest require 2 parameter
IsCheckOnly : It indicates whether the asynchronous request compiles the code without making any changes to the organization (true) or compiles and saves the code (false).
MetadataContainerId : Provide the Id of Metadata Container which we have stored in variable.
* Author            :   Gopi Marri
* Last Modified By  :  
* Version           :   1.0
* Params            :   mid: MetadaContainserId 

*************************************************************************************/
    
    private static void createContainerAsyncRequest(String mid) {
        
        try{
            Http httpObj = new Http();
            HttpRequest req = new HttpRequest();
            req.setHeader('Accept', 'application/json');
            req.setHeader('Content-Type', 'application/json');
            req.setHeader('Authorization', 'Bearer ' + UserInfo.getSessionId());
            req.setHeader('Authorization', 'OAuth ' + UserInfo.getSessionId()); 
            req.setEndpoint(url.getOrgDomainUrl().toExternalForm() +'/services/data/v48.0/tooling/sobjects/containerAsyncRequest');
            req.setMethod('POST');
            req.setBody('{"MetadataContainerId" : "'+mid+'", "IsCheckOnly": "false", "IsRunTests": "false"}');
            HttpResponse resp = httpObj.send(req);
            if (resp.getStatusCode() == 201 ) {  
                System.debug(mid+ 'createContainerAsyncRequest resp***'+ resp);
                Map<String,Object> rmp = (Map<String,Object>)JSON.deserializeuntyped(resp.getBody());
                //  containerId = (String)rmp.get('id');// used to save containerId
            } 
            else {  
                throw new CalloutException(resp.getBody());  
            }      
        }
        catch(Exception ex){
            System.debug('Exception from createContainerAsyncRequest***'+ ex.getMessage());
            throw ex; 
        }
    }
    
}