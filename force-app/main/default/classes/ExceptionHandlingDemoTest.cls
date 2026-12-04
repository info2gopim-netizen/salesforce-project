@isTest
public class ExceptionHandlingDemoTest 
{
    @testSetup
    static void createTestData()
    {
        /*Account acct = new Account(Name='TestAccount');
insert acct; */
        
        Account acctObj = TestDataFactory.createAccounts(1)[0];
        Asset assetObj = TestDataFactory.createAssets(1, acctObj)[0];
        /*Asset asstObj = new Asset(Name='TestAsset',Status='Shipped',AccountId=acct.Id);
insert asstObj;*/
    }
    
    @isTest
    private static void getAssetDetailsTest1()
    {
        Asset assetObj = [SELECT Id,Name,Status from Asset LIMIT 1];
        System.debug('Queried Data***'+assetObj);
        Test.startTest();
        ExceptionHandlingDemo.getAssetDetails(assetObj.status);
        Test.stopTest();
    }
    
    @isTest
    private static void getAssetDetailsExceptionTest()
    {
        String actualException;
        String expectedException = 'System.ListException: List index out of bounds: 0';
        String assetStatus = null;
        try
        {
            Test.startTest();
            ExceptionHandlingDemo.getAssetDetails(assetStatus);
            Test.stopTest();
        }
        catch(Exception ex)
        {
            actualException =  ex.getMessage();
            System.debug('actualException**'+ actualException);
        }
        System.assertNotEquals(expectedException, actualException, 'It will catch system exception');
    }
}