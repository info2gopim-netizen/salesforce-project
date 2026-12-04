public class ExceptionHandlingDemo {
    
    public static String getAssetDetails(String assetStatus) {
        try {
            List<Asset> assetList = [SELECT Id,Name,Status from Asset WHERE status =:assetStatus LIMIT 2];
            return assetList[0].Name;
        } 
        catch (Exception ex) {
            System.debug('Error response from getAssetDetails:'+ex.getMessage());
            throw ex;
        }
        
    }
}