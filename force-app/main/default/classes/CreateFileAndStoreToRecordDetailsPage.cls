public class CreateFileAndStoreToRecordDetailsPage {

    public static boolean createTextFile(){
        
        Boolean isFileCreationSuccess;
        try{
           Account acctResult = [SELECT ID,Name FROM Account LIMIT 1];
           System.debug('AccountId*** '+ acctResult.Id);
           isFileCreationSuccess = createResponseJSONFile('{"fruit":"Apple","size":"Large","color":"Red"}', acctResult.Id, acctResult.Name);
            
        }
        catch(Exception ex){
            isFileCreationSuccess = false;
        }
        return isFileCreationSuccess;
    }

    
    private static Boolean createResponseJSONFile(String jsonRequestBody, String acctId, String acctName) {
        
        Boolean createFileResult = true;
        
        try {
            
            String reqJSONString = jsonRequestBody;
            String fileName = acctName +'_'+System.now()+'_Response';
            ContentVersion conVer = new ContentVersion();
            conVer.ContentLocation = 'S'; // to use S specify this document is in Salesforce, to use E for external files
            conVer.PathOnClient = fileName + '.txt'; // The files name, extension is very important here which will help the file in preview.
            conVer.Title = fileName; // Display name of the files   
            conVer.VersionData =  Blob.valueof(reqJSONString); // converting your JSON string to Blob
            insert conVer;    //Insert ContentVersion
            
            // First get the Content Document Id from ContentVersion Object
            Id conDoc = [SELECT ContentDocumentId FROM ContentVersion WHERE Id =:conVer.Id].ContentDocumentId;
            //create ContentDocumentLink  record 
            ContentDocumentLink conDocLink = New ContentDocumentLink();
            conDocLink.LinkedEntityId = acctId; // Specify RECORD ID here i.e Any Object ID (Standard Object/Custom Object)
            conDocLink.ContentDocumentId = conDoc;  //ContentDocumentId Id from ContentVersion
            conDocLink.shareType = 'I';  // V ==> Only View,C ==>The user can explicitly view edit,I==>The user’s permission is determined by the related record. 
           // conDocLink.Visibility = 'InternalUsers';
            insert conDocLink;
            
        } catch(Exception ex) {
            
            createFileResult = false; 
            System.debug('Exception occured in the createResponseJSONFile method*****'+ ex.getMessage()); 
        }
        
        return createFileResult;
    }   
    
}