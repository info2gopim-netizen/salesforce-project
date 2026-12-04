public class UploadDocumentControllerExtension
{
    public UploadDocumentControllerExtension(ApexPages.StandardController controller)
    {
        Document doc = (Document)controller.getRecord();
        SYstem.debug('Document Information ==> '+ doc);
        doc.FolderId = UserInfo.getUserId();//this puts it in My Personal Documents
        SYstem.debug('Document Folder ==> '+ doc.FolderId);
    }
    
}