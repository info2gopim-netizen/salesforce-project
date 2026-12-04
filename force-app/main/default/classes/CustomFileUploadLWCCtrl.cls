public class CustomFileUploadLWCCtrl {
 
    @AuraEnabled
    public static String uploadFile(String fileName, String base64Data, Id recordId) {
        // Decoding the base64Data
        base64Data = EncodingUtil.urlDecode(base64Data, 'UTF-8');
        ContentVersion cv = new ContentVersion();
        cv.Title = fileName;
        cv.PathOnClient = '/' + fileName;
        cv.FirstPublishLocationId = recordId;
        cv.VersionData = EncodingUtil.base64Decode(base64Data);
        cv.IsMajorVersion = true;
        try {
            Insert cv;
        } catch (Exception exp) {
            throw new AuraHandledException(exp.getMessage());
        }
       
        return 'File upload successfully!';
    }
}