public class QueueableAccountExample implements Queueable {
    public List<Account> accList ; 
    public String accountId;
    public String industry;
    public QueueableAccountExample(List<Account> accList){
        this(accList, null, null);
    }
    public QueueableAccountExample(List<Account> accList, String accountId){
        this(accList, accountId, null);
    }
    public QueueableAccountExample(List<Account> accList, String accountId, String industryVal){
        this.accList = accList ;  
        this.accountId = accountId;
        this.industry = industry;
    }
    public void execute(QueueableContext context) {
        for(Account acc :accList){
            // Update the Account Name 
            acc.Name = acc.Name + 'GMTest';
        }
        update accList;
    }
}


/*List<Account> accList = [Select Id , Name from Account ];
ID jobID = System.enqueueJob(new QueueableAccountExample(accList));
System.debug('jobID'+jobID);*/