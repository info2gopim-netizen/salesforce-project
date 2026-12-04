global class BatchApexDemo2 implements Database.Batchable<SObject> {
    
    Integer totalNumber = 0;
    global Database.QueryLocator start(Database.BatchableContext bc){
        System.debug('start***'+ totalNumber);
        return Database.getQueryLocator('SELECT Id,Name FROM Account LIMIT 100');
    }
    
    global void execute(Database.BatchableContext bc, List<Account> scopeAcct){
        for(Integer i=0 ; i <=5; i++){
            totalNumber++;
        }
        System.debug('execute totalNumber***'+ totalNumber);
    }
    
    global void finish(Database.BatchableContext bc){
        System.debug('Finish totalNumber**'+ totalNumber);
    }
}

/*  
BatchApexDemo2 batchJobsObj = new BatchApexDemo2();
Database.executeBatch(batchJobsObj, 10);*/