@isTest
public class Apex10_DMLDatabaseDemoTest {
    
    @testSetup
    static void loadTest(){
        List<Account> acctList = TestDataFactory.createAccounts(30);
    }
    
    private static testMethod void databaseInsertDemoTest(){
        
        List<Account> acctList = TestDataFactory.createAccounts(12);
        test.startTest();
        Apex10_DMLDatabaseDemo.databaseInsertDemo();
        test.stopTest();
        System.assertEquals(12, acctList.size());
    }
    
    private static testMethod void dbUpdateDemoTest(){
        
        List<Account> lstAccToUpdate = new List<Account>();
        for(Account aIterator : [Select id, Name, Industry From Account  limit 10]) {
            aIterator.Industry = 'Banking';
            lstAccToUpdate.add(aIterator);
        }
        test.startTest();
        Database.SaveResult[] results = Database.update(lstAccToUpdate,false);
        for(Database.SaveResult result: results ){
            system.assert(result.issuccess());
        }  
        Apex10_DMLDatabaseDemo.dbUpdateDemo();
        test.stopTest();
        System.assertEquals(10, lstAccToUpdate.size());
    }
    
    private static testMethod void dbDeleteDemoTest(){
        
        
        List<Account> acctList = [SELECT Id,Name FROM Account limit 12];
        test.startTest();
        Database.DeleteResult[] results = Database.Delete(acctList,false);
        for(Database.DeleteResult result: results ){
            system.assert(result.issuccess());
        }  
        Apex10_DMLDatabaseDemo.dbDeleteDemo();
        test.stopTest();
        
    }
    
    private static testMethod void dbUnDeleteDemoTest(){
        List<Account> acctList = [SELECT Id,Name FROM Account  limit 12 ALL ROWS];
        test.startTest();
        Apex10_DMLDatabaseDemo.dbUnDeleteDemo();
        Database.UndeleteResult[] results = Database.Undelete(acctList,false);
        for(Database.UndeleteResult result: results ){
            system.assert(!result.issuccess());
        }  
        test.stopTest();
        
    }
}