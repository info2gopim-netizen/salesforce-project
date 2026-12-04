public class ToolingAPICreateApex {
    
    private static String endpoint = 'https://gmlwc-dev-ed.my.salesforce.com/services/data/v48.0/tooling/sobjects';
    private  static String containerId = null;
    private  static String apexMemberId = null;
    public static String responseApexClassId = null;
    
    public static String createApexClassUsingRESTAPI(String inputClassName) {
        
        String isClassCreationSuccess;
        try {
            
            Http httpObj = new Http();
            HttpRequest req = new HttpRequest();
            req.setHeader('Accept', 'application/json');
            req.setHeader('Content-Type', 'application/json');
            req.setEndpoint(url.getOrgDomainUrl().toExternalForm() +'/services/data/v48.0/sobjects/ApexClass');
            req.setMethod('POST');
            req.setHeader('Authorization', 'Bearer ' + UserInfo.getSessionId());
            req.setBody( '{"Name":"'+inputClassName+'","Body":"public class '+inputClassName+' {}"}');
            HttpResponse resp = httpObj.send(req);
            Map<String,Object> rmp = (Map<String,Object>)JSON.deserializeuntyped(resp.getBody());
            isClassCreationSuccess = (String)rmp.get('id');
            responseApexClassId = (String)rmp.get('id');
            if(isClassCreationSuccess != null) {
                createMetadataContainer();
                System.debug('responseApexClassId***'+ responseApexClassId);
                // deleteApexClassUsingRESTAPI(isClassCreationSuccess);
            }
            System.debug(isClassCreationSuccess);
            System.debug(resp);
        }
        catch(Exception ex){
            isClassCreationSuccess = ex.getMessage();
        }
        return isClassCreationSuccess;
    }  
    
    public static void createMetadataContainer() {
        
        Http httpObj = new Http();
        HttpRequest req = new HttpRequest();
        req.setHeader('Content-Type', 'application/json');
        req.setEndpoint(url.getOrgDomainUrl().toExternalForm() +'/services/data/v48.0/tooling/sobjects/MetadataContainer');
        req.setMethod('POST');
        req.setHeader('Authorization', 'Bearer ' + UserInfo.getSessionId());
        req.setBody('{"Name":"MetaContainerClassTest6"}');
        HttpResponse resp = httpObj.send(req);
        System.debug('resp***'+ resp);
        Map<String,Object> rmp = (Map<String,Object>)JSON.deserializeuntyped(resp.getBody());
        containerId = (String)rmp.get('id');// used to save containerId
        String classBody = 'public class MetaContainerClassTest6 {  Integer danger = 12;}';
        System.debug('containerId***'+ containerId);
        createApexClassMember(containerId, '01p0o00000HC9QKAA1',  classBody);       
    }
    
    // mid: MetadaContainserId , axid: apexclass Id classBody: Apex class body (updated)
    public static void createApexClassMember(String mid, String axid, String classBody) {
        
        Http httpObj = new Http();
        HttpRequest req = new HttpRequest();
        req.setHeader('Content-Type', 'application/json');
        req.setEndpoint(url.getOrgDomainUrl().toExternalForm() +'/services/data/v48.0/tooling/sobjects/ApexClassMember');
        req.setMethod('POST');
        req.setHeader('Authorization', 'Bearer ' + UserInfo.getSessionId());
        req.setBody('{"MetadataContainerId" : "'+mid+'", "ContentEntityId" : "'+axid+'", "Body": "'+classbody+'"}');
        System.debug('{"MetadataContainerId" : "'+mid+'", "ContentEntityId" : "'+axid+'", "Body": "'+classbody+'"}');
        HttpResponse resp = httpObj.send(req);
        System.debug('createApexClassMember resp***'+ resp);
        Map<String,Object> rmp = (Map<String,Object>)JSON.deserializeuntyped(resp.getBody());
        apexMemberId = (String)rmp.get('id');// used to save containerId
        System.debug('apexMemberId** '+ apexMemberId);
        createContainerAsyncRequest(containerId);
    }
    
    
    public static void createContainerAsyncRequest(String mid) {
        Http httpObj = new Http();
        HttpRequest req = new HttpRequest();
        req.setHeader('Accept', 'application/json');
        req.setHeader('Content-Type', 'application/json');
        req.setHeader('Authorization', 'Bearer ' + UserInfo.getSessionId());
        req.setEndpoint(url.getOrgDomainUrl().toExternalForm() +'/services/data/v48.0/tooling/sobjects/containerAsyncRequest');
        req.setMethod('POST');
        req.setBody('{"MetadataContainerId" : "'+mid+'", "IsCheckOnly": "false", "IsRunTests": "false"}');
        HttpResponse resp = httpObj.send(req);
        System.debug('createContainerAsyncRequest resp***'+ resp);
        Map<String,Object> rmp = (Map<String,Object>)JSON.deserializeuntyped(resp.getBody());
        containerId = (String)rmp.get('id');// used to save containerId
    }
    
    
    
    
    
    public static String deleteApexClassUsingRESTAPI(String apexClassId) {
        
        String isClassCreationSuccess;
        try {
            
            Http httpObj = new Http();
            HttpRequest req = new HttpRequest();
            req.setHeader('Accept', 'application/json');
            req.setHeader('Content-Type', 'application/json');
            req.setEndpoint(url.getOrgDomainUrl().toExternalForm() +'/services/data/v48.0/sobjects/ApexClass/'+apexClassId);
            req.setMethod('DELETE');
            req.setHeader('Authorization', 'Bearer ' + UserInfo.getSessionId());
            HttpResponse resp = httpObj.send(req);
            Map<String,Object> rmp = (Map<String,Object>)JSON.deserializeuntyped(resp.getBody());
            isClassCreationSuccess = (String)rmp.get('id');
            System.debug(isClassCreationSuccess);
            System.debug(resp);
        }
        catch(Exception ex){
            isClassCreationSuccess = ex.getMessage();
        }
        return isClassCreationSuccess;
    }    
    
    
}