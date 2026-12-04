/** Before this class please have a look into the 1.CustomIteratorDemo ,2.CustomIterableExtendsDemo*/
global class IterableBatchDemo implements Database.Batchable<Opportunity> {
    
    private static FINAL String DESCRIPTION_TXT = 'I am form Batch Iterable class.';
    
    global Iterable<Opportunity> start(Database.BatchableContext bc){
        
        return new CustomIterableExtendsDemo();
    }
    
    global void execute(Database.BatchableContext bc,List<Opportunity> scope){
        
        List<Opportunity> listOppsToUpdate = new List<Opportunity>();
        
        for(Opportunity opps: scope ){
            opps.Description = DESCRIPTION_TXT;
            listOppsToUpdate.add(opps);
        }
        update listOppsToUpdate;
        
    }
    
    global void finish(Database.BatchableContext bc){
        
    }
    
    
}