public class InterviewQuestions {
    
    public static void getSObjectPicklistValues()
    {
        Schema.DescribeFieldResult fresult = Account.Industry.getDescribe();
        List<Schema.PicklistEntry> pickValues = fresult.getPicklistValues();
        For(schema.PicklistEntry peobj : pickValues)
        {
            System.debug('Label>>>>>'+peobj.getLabel()+'----Value>>>>>>>'+peobj.getValue());
        }
        System.debug('pickValues'+pickValues);
    }
    
    public static void convertingListtoMap()
    {
        //Convertion list to Map without for loop
        List<Account> acctList = [Select Id,Name,Industry from Account];
        Map<String,Account> acctMap = new Map<String,Account>(acctList);
        System.debug('acctMap>>>>>'+acctMap);
    }
    
    public static void getOrgwiseApexCodeCoverage(){
        
        String environmentURL = URL.getSalesforceBaseUrl().toExternalForm() + '/services/data/v37.0/tooling/query/?q=SELECT+PercentCovered+FROM+ApexOrgWideCoverage';
        
        HttpRequest req = new HttpRequest();
        req.setHeader('Authorization', 'Bearer ' + UserInfo.getSessionID());
        req.setHeader('Content-Type', 'application/json');
        req.setEndpoint(environmentURL);
        req.setMethod('GET');
        
        Http h = new Http();
        try{
            HttpResponse resp = h.send(req);
            //System.debug(h.send(req).getBody()); 
            /***************Response****************
{"size":1,"totalSize":1,"done":true,"queryLocator":null,"entityTypeName":"ApexOrgWideCoverage",
"records":[{"attributes":{"type":"ApexOrgWideCoverage","url":"/services/data/v37.0/tooling/sobjects/ApexOrgWideCoverage/7160o000000bxjEAAQ"},"PercentCovered":11}]} **************/
            
            if(resp.getStatusCode() == 200) {
                
                Map<String,Object> respDeserialize = (Map<String,Object>)JSON.deserializeUntyped(resp.getBody());
                System.debug('totalSize*******'+ respDeserialize.get('totalSize'));
                List<Object> recordsObj = (List<Object>)respDeserialize.get('records');
                
                for(Object obj: recordsObj){
                    //Converting each object into map of key and value
                    Map<String,Object> objMap = (Map<String,Object>)obj;
                    System.debug('PercentCovered*******'+ String.valueOf(objMap.get('PercentCovered')));
                 
                    System.debug('Attributes>>'+ objMap.get('attributes'));
                    //Converting Attributes node to Map<String,Object>                                 
                    Map<String,Object> attributesMap = (Map<String,Object>)objMap.get('attributes');
                    System.debug('attributesMap>>'+ attributesMap);
                    System.debug('Object Type>>>'+ attributesMap.get('type'));
                    System.debug('Object Type>>>'+ attributesMap.get('url'));   
                } 
            }
        }
        catch(Exception ex){
            System.debug('Exception Occrured'+ex.getMessage());
        }
        
    }    
}