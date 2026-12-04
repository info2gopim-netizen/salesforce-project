global class QueuableApexDemo1 implements Queueable {
    
    String industryval;
    List<Account> acctList;    
    public QueuableApexDemo1(List<Account> acctList,String industryVal){
        this.industryval = industryVal;
        this.acctList = acctList;
    }
    
    global void execute(QueueableContext queueCtxt){
        
        for(Account acct: acctList){
            acct.Description = 'Updating From Queueable Apex';
            acct.Industry = industryval;
        }
        System.debug('Before update record list***'+ acctList);
        update acctList;
    }
    
}

/**Ananymous Block Code**
 * Account acct = new Account(Name='QueuableApexDemo1');
insert acct;

List<Account> acctList = [SELECT Id,Name,Industry FROM Account WHERE Name='QueuableApexDemo1'];

Id jobId = System.enqueueJob(new QueuableApexDemo1(acctList,'Government'));
System.debug('Queue Job Id:  '+ jobId); **/