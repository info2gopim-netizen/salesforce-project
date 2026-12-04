global class QueuableApexChainDemo implements Queueable {
    
    global void execute(QueueableContext qc){
        
        //Delete existing account
        List<Account> acctListDel = [SELECT Id,Name,Industry FROM Account WHERE Name='QueuableApexDemo1'];
        delete acctListDel;
        
        //Create a New Account
        Account acct = new Account(Name='QueuableApexDemo1');
        insert acct;
        
        //Query to recently created account.
        List<Account> acctList = [SELECT Id,Name,Industry FROM Account WHERE Name='QueuableApexDemo1'];
        
        //Call another QueuableApexDemo1 class to chain
        Id jobId = System.enqueueJob(new QueuableApexDemo1(acctList,'Government'));
        System.debug('QueuableApexDemo1 Job Id:  '+ jobId);
    }
    
}