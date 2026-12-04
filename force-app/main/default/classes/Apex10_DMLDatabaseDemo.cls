public class Apex10_DMLDatabaseDemo {
    
    /** Database.insert Demo**/
    
    public static void databaseInsertDemo(){
        
        Map<Object,String> errorDetails = new Map<Object,String>();
        Account acct1 = new Account(Name='');
        Account acct2 = new Account(Name='Delete2');
        Database.SaveResult[] dbRslt = Database.insert(new Account[] {acct1,acct2},false);
        System.debug('SaveResult>>'+ dbRslt);
        for( Database.SaveResult rs: dbRslt){
            if(!rs.isSuccess()){
                for(Database.Error errObj: rs.getErrors()){
                    errorDetails.put(rs.getId(), errObj.getMessage());
                    System.debug('Error Details>>>'+ errObj.getMessage());
                } 
            }
        }
        System.debug('Result>>>'+errorDetails);
        //SaveResult>>(Database.SaveResult[getErrors=(Database.Error[getFields=(Name);getMessage=Required fields are missing: [Name];getStatusCode=REQUIRED_FIELD_MISSING;]);getId=null;isSuccess=false;], Database.SaveResult[getErrors=();getId=0010o00002b3lA9AAI;isSuccess=true;])
        
    }
    
    /* Below piece of code is used to update the records**/
    
    public static void dbUpdateDemo(){
        
        List<Account> lstAccToUpdate = new List<Account>();
        for(Account aIterator : [Select id, Name, Industry From Account WHERE Name like 'Go%' limit 10]) {
            aIterator.Industry = 'Banking';
            lstAccToUpdate.add(aIterator);
        }
        if(lstAccToUpdate != null && !lstAccToUpdate.isEmpty()) {
            Database.SaveResult[] result = Database.update(lstAccToUpdate,false);
            for(Integer i=0; i < result.size(); i++) {
                if(result.get(i).isSuccess()) {
                    System.debug('Records are updated Successfully');
                } 
                else if(!result.get(i).isSuccess()) {
                    Database.Error errors =  result.get(i).getErrors().get(0);
                    System.debug('Error Occurs While Processing The Record'+errors.getMessage());
                    System.debug('Failure Record Ids While Updating'+result.get(i).Id);
                }
            }
        }
    }
    
    /** Below method is used to delete the records**/
    
    public static void dbDeleteDemo(){
        
        try{
            
            List<Account> acctList = [SELECT Id,Name FROM Account WHERE Name = 'Delete2'];
            if(acctList.size() > 0 && !acctList.isEmpty()){
                
                Database.DeleteResult[] delRslts = Database.delete(acctList, false); // Setting the opt_allOrNone argument to false is a way to avoid getting an exception when a DML operation fails
                for(Database.DeleteResult rslt: delRslts){
                    if(!rslt.isSuccess()){
                        Database.Error erroDetails = rslt.getErrors()[0];
                        System.debug('Error Details'+ erroDetails);
                    }else{
                        System.debug('Succesfully records deleted.-->'+ rslt.getId());
                    }
                }
                
            }else{
                System.debug('No records to delete!!!');
            }
            
        }catch(Exception e){
            System.debug('Exception is occured due to '+ e.getMessage());
        }
        
    }
    
    public static void dbUnDeleteDemo(){
        
        Map<String,String> restoredIdsMap = new Map<String,String>();
        
        try{
            
            List<Account> acctList = [SELECT Id,Name FROM Account WHERE Name = 'Delete2' ALL ROWS];
            if(acctList.size() > 0 && !acctList.isEmpty()){
                
                Database.UndeleteResult[] undelReslt = Database.undelete(acctList, false); // Setting the opt_allOrNone argument to false is a way to avoid getting an exception when a DML operation fails
                //Iterate through the results and get the first error for each failed record.
                for(Database.UndeleteResult rslt: undelReslt){
                    if(!rslt.isSuccess()){
                        Database.Error erroDetails = rslt.getErrors()[0];
                        System.debug('Error Details'+ erroDetails);
                    }else{
                        restoredIdsMap.put(rslt.id, rslt.getId());
                        System.debug('Succesfully records undeleted.-->'+ rslt.getId());
                    }
                }
                System.debug('Restored records Map'+ restoredIdsMap);
            }
        }catch(Exception e){
            System.debug('Exception is occured due to '+ e.getMessage());
        }
        
    }
    
    
}