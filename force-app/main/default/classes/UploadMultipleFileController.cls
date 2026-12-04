public class UploadMultipleFileController {
    
    @AuraEnabled
    public static List<String> getFile(String[] contentVersionId) {
        List<String> returnList = new List<String>();
        try{
            List<ContentVersion> contentIdList = [SELECT ContentDocumentId FROM ContentVersion WHERE Id in :contentVersionId];
            
            for(ContentVersion contentVersion : contentIdList){
                returnList.add(contentVersion.ContentDocumentId);
            }
        }catch (Exception ex) {
            System.debug('[CS_UploadMultipleFileController] Exception: ' + ex.getMessage());
            // Instead of returning null, consider returning an empty list to avoid potential NullPointerExceptions in the caller.
            return new List<String>();
        }
        
        return returnList;
    }
    
    
}