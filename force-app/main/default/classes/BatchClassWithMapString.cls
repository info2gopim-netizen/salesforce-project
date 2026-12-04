/*This class is used to process the business rules after Telesales_FileUploader class asynchronusly to avoid
soql exception*/
global class BatchClassWithMapString implements  Database.Batchable<String>{
    
    Map<String, Integer> requestIdList = new Map<String, Integer>();
   // Integer totalBatchesProcessed = 0;
    
    public BatchClassWithMapString(Map<String, Integer> requestIdList ){
        this.requestIdList = requestIdList;
    }
    
    public Iterable<String> start(Database.BatchableContext BC){
        List<String> requestIdListTobeProcessed = new List<String>();
        requestIdListTobeProcessed.addAll(requestIdList.keySet());
        return requestIdListTobeProcessed;
    }
    
    public void execute(Database.BatchableContext BC, List<String> reqIds){
         system.debug('@@@@listOfIds:'+reqIds.size());
        for(String importIdVal: reqIds){
            Integer csvRecordCount = requestIdList.get(importIdVal);
            if(csvRecordCount >=1){
             
                //Todo
            }
            
        }
    }
    
    public void finish(Database.BatchableContext BC){
         System.debug('Batch Completed succesfully');
    }
}