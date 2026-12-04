@isTest
public class BatchApexDemoTest {
    
    @testSetup
    public static void createData(){
        List<Contact> listCons = TestDataFactory.createcontacts(20);
    }
    
    public testMethod static void testBatchApex(){
        Test.startTest();
        BatchApexDemo demoObj = new BatchApexDemo();
        Id  batchId = Database.executeBatch(demoObj);
        Test.stopTest();
        System.assertEquals(20, [SELECT COUNT() FROM Contact]);
    }
    
    
    public testMethod static void testScheduleApex(){
        Test.startTest();
        BatchApexDemo demoObj = new BatchApexDemo();
        SchedulableContext contx;
        demoObj.execute(contx);
        Test.stopTest();
    }
    
    
    public testMethod static void testErrorHandling(){
        String actualError = '';
        String expectedErro = 'Argument \'batchable\' cannot be null';
        try{
            Test.startTest();
            BatchApexDemo demoObj = new BatchApexDemo();
            Id  batchId = Database.executeBatch(null);
            Test.stopTest();
        }
        catch(Exception e){
            System.debug('Error Message:'+e.getMessage());
            actualError = e.getMessage();
        }
        System.assertEquals(expectedErro, actualError, 'Expected exception');
        
    }
}