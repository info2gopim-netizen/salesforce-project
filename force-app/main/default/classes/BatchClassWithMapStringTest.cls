@isTest
public class BatchClassWithMapStringTest {
    
    @isTest static void test_BatchClassMap() {
        Test.startTest();
        Map<String, Integer> requestIdList = new Map<String, Integer>();
        for(Integer i=0;i<=10;i++){
            requestIdList.put('Name'+i, i++);
        }
        BatchClassWithMapString timeslots = new BatchClassWithMapString(requestIdList);
        Database.executeBatch(timeslots,2);
        Test.stopTest();
    }
    
}