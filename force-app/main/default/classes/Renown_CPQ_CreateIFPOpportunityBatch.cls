/*********************************************************************************************
* @ClassName                : Renown_CPQ_CreateIFPOpportunityBatch
*  @testClass               : Renown_CPQ_CreateIFPOpportunityBatchTest
* @Description              : Batch class to Create Opportunities for existing IFP Contracts.
* @Reason for Class Sharing : None 
* @Author                   : PwC
* @RevisionHistory          : 
* @Version          Date              Changes made 
ver-01           29-Oct-2021      Initial Draft
//Id jobId = Database.executeBatch(new Renown_CPQ_CreateIFPOpportunityBatch(), 1);
***********************************************************************************************/
public class Renown_CPQ_CreateIFPOpportunityBatch implements Database.Batchable<String>,Database.Stateful {
    
    private static final String CSV_FILE_NAME = 'ContractIds';
    private String priceBookId = null;
    public Integer totalRecordsProcessedCount = 0;
    
    public Iterable<String> start(Database.BatchableContext BC) {
        
        priceBookId = [SELECT id,name FROM Pricebook2 WHERE (Name = 'Standard Price Book') LIMIT 1].Id;
        List<String> listContractIds = new List<String>();
        //Reading CSV file from static resource
        StaticResource contactResource = [Select Body From StaticResource where Name=:CSV_FILE_NAME];
        blob conCsv = contactResource.Body;
        String cContentFile = conCsv.toString();
        List<String> cFilelines = cContentFile.split('\n');
        
        for (Integer i=1;i<cFilelines.size();i++){
            
            List<String> cInputvalues = cFilelines[i].split(',');
            String sContractId = cInputvalues[0]; //Reading ContractId from the file.
            listContractIds.add(sContractId.replaceAll('(\r\n|\r)$','')); 
        }
        if(test.isRunningTest()){
            listContractIds = new List<String>();
            for(Contract objCont: [Select Id from Contract]){
                listContractIds.add(objCont.Id);
            }
        }
        return listContractIds;
        // return new List<String>{'8000500000072Yx'};
    }
    public void execute(Database.BatchableContext bcContext, List<String> listContractsToBeProcessed){
        
        System.debug('myString**'+ listContractsToBeProcessed);
        totalRecordsProcessedCount += listContractsToBeProcessed.size();
        List<Opportunity> listToCreate = new List<Opportunity>();
        List<String> listContIds = new List<String>();
        List<Contract> listCons = [SELECT id,accountid,account.name,account.Owner.Id FROM Contract 
                                   WHERE ID  IN:listContractsToBeProcessed];
        for(Contract contObj: listCons){
            Opportunity opptObj = new Opportunity();
            opptObj.Name = contObj.Account.Name+'-Opportunity';
            opptObj.StageName = 'Closed Won';
            opptObj.Pricebook2Id = priceBookId;
            //opptObj.RecordTypeId = Schema.SObjectType.Opportunity.getRecordTypeInfosByName().get('Individual').getRecordTypeId();
            opptObj.AccountId = contObj.accountid;
            opptObj.ContractId = contObj.Id;
            opptObj.CloseDate = System.today();
            opptObj.OwnerId = contObj.Account.Owner.Id;
            listToCreate.add(opptObj);
        }
        if(listToCreate.size() > 0){
            insert listToCreate;
            System.debug('listToCreate**'+ listToCreate);
        }
        
    }
    
    public void finish(Database.BatchableContext info) {
        // Below line print Total amount of records processed in this Batch Job
        system.debug('Total amount of records processed :' + totalRecordsProcessedCount);  
    }
}