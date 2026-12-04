/*
    @HttpGet	Read	Reads or retrieves records.
    @HttpPost	Create	Creates records.
    @HttpDelete	Delete	Deletes records.
    @HttpPut	Upsert	Typically used to update existing records or create records.
    @HttpPatch	Update	Typically used to update fields in existing records.  */

@RestResource(urlMapping='/Cases/*')
global with sharing class RestWebserviceCreation 
{
    
    //Use following URI in workbench /services/apexrest/Cases/5007F000002ArQc
    @HttpGet
    global static Case getCaseById()
    {
        RestRequest req = RestContext.request; 
        //Get the Id from URL parameter
        String caseId = req.requestURI.substring(req.requestURI.lastIndexOf('/')+1);
        Case cases = [Select CaseNumber,Subject,Status,Origin,Priority from Case where Id=:caseId];
        return cases;
    }
    
                /* /services/apexrest/Cases/
                {
                  "subject":"Laptop is Notworking",
                  "status":"Not Working",
                  "origin":"Web",
                  "priority":"High"
               }*/
    @HttpPost
    global static ID createCase(String subject,String status,String origin,String priority)
    {
        Case cs = new Case();
        cs.Subject = subject;
        cs.Status = status;
        cs.Origin = origin;
        cs.Priority = priority;
        insert cs;
        return cs.Id;
    }
    
    //  /services/apexrest/Cases/5007F000004AykhQAC
    @HttpDelete
    global static void deleteCase()
    {
        RestRequest req = RestContext.request;
        String caseId = req.requestURI.substring(req.requestURI.lastIndexOf('/')+1);
        Case cases = [Select CaseNumber from Case where Id=:caseId];
        delete cases;
    }
    
    /* /services/apexrest/Cases/
     * {
          "id": "5007F000004AylQ",
          "status" : "Working",
          "subject" : "Bigfoot Sighting!",
          "priority" : "Medium"
       } 
*/
    @HttpPut
   global static ID upsertCase(String subject, String status,String origin, String priority, String id)
   {
       Case thisCase = new Case(Id=id,Subject=subject,Status=status, Origin=origin, Priority=priority);
        // Match case by Id, if present.Otherwise, create new case.
        upsert thisCase;
        // Return the case ID.
        return thisCase.Id;
    }

    ///services/apexrest/Cases/5007F000004AylQ
    //{ "status" : "Escalated", "priority" : "High"}
    
    @HttpPatch
    global static ID updateCaseFields() 
    {
        RestRequest request = RestContext.request;
        String caseId = request.requestURI.substring(request.requestURI.lastIndexOf('/')+1);
        Case thisCase = [SELECT Id FROM Case WHERE Id = :caseId];
        
        // Deserialize the JSON string into name-value pairs
        Map<String, Object> params = (Map<String, Object>)JSON.deserializeUntyped(request.requestbody.tostring());
        System.debug('Params :'+ params);
        // Iterate through each parameter field and value
        for(String fieldName : params.keySet()) {
            // Set the field and value on the Case sObject
            thisCase.put(fieldName, params.get(fieldName));
             System.debug('Filed Names ==> :'+ fieldName);
        }
          System.debug('Before update Case ==> :'+ thisCase);
        update thisCase;
        return thisCase.Id;
    }    
 
}