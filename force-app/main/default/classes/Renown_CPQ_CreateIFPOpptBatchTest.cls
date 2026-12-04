/*********************************************************************************************
* @ClassName                : Renown_CPQ_CreateIFPOpportunityBatchTest
* @Description              : Test class for the batch Renown_CPQ_CreateIFPOpportunityBatch
* @Reason for Class Sharing : None 
* @Author                   : PwC
* @RevisionHistory          : 
* @Version          Date              Changes made 
ver-01           29-Oct-2021      Initial Draft
***********************************************************************************************/
@isTest
public class Renown_CPQ_CreateIFPOpptBatchTest {
    
    @testSetup static void setup(){
        
        List<Account> AccountList = new List<Account>{
            new Account(Name='Test'),
                new Account(Name='Test2')
                };
                    Insert AccountList;
   
        
        List<Contract> conList = new List<Contract> {
            new Contract(AccountId=AccountList[0].Id,Status='Draft')
                };
                    insert conList;
        
        //Instantiate the Pricebook2 record with StandardPricebookId
        Pricebook2 standardPricebook = new Pricebook2(
            Id = Test.getStandardPricebookId(),
            IsActive = true
        );
        
        //Execute an update DML on the Pricebook2 record, to make IsStandard to true
        Update standardPricebook;
        
        //Query for the Pricebook2 record, to check IsStandard field
        standardPricebook = [SELECT Id, IsStandard FROM Pricebook2 WHERE Id = :standardPricebook.Id];
        //It should return true
        System.assertEquals(true, standardPricebook.IsStandard);
    }
    
    @isTest
    static void runIFPOpporunityCreateBatch(){
        List<Contract> contractsOriginal = [SELECT Id, Status FROM Contract];
        List<Pricebook2> listPriceBooks = [SELECT Id, IsStandard FROM Pricebook2];
        Map<String, Object> ipInput = new Map<String, Object> ();
        Map<String, Object> ipOutput = new Map<String, Object> ();
        Map<String, Object> ipOptions = new Map<String, Object> ();
        Test.startTest();
        Renown_CPQ_CreateIFPOpportunityBatch runBatch = new Renown_CPQ_CreateIFPOpportunityBatch();
        Id batchId = Database.executeBatch(runBatch);
        Test.stopTest();
    }
    
}