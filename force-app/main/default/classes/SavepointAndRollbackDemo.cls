/* In the example below we will see all the points that we have discussed above. A visualforce page below has a controller that has three dml transactions happening one after another.
*  An account record is inserted then a contact record and finally a Opportunity record is created. In order to demo rollback,I am not passing opportunity mandatory field name record
*  get created and hence throw a dml exception and then we can see rollback demo. */

public class SavepointAndRollbackDemo {
    
    public Boolean showResult{set;get;}
    public String operationName {set;get;}
    public Account newAcctCeation;
    public Contact newContactCreation;
    public Opportunity newOpportunityCreation;
    public List<Account> acctList{set;get;}
    public List<Contact> consList{set;get;}
    public List<Opportunity> oppsList{set;get;}
    
    public SavepointAndRollbackDemo(){
        
        showResult = false;
        
    }
    
    public void insertRecordsWithOutRollback(){
        
        showResult = true;
        operationName = 'Results without Savepoin and Rollback';
        try{
            
            newAcctCeation = new Account(Name ='SavepointTest');
            insert newAcctCeation;
            
            newContactCreation = new Contact(FirstName='Savepoint',LastName='Test');
            insert newContactCreation;
            
            newOpportunityCreation = new Opportunity(Name='SavepointTest',Amount=234,StageName='Closed Won',CloseDate=System.today(),Type='New Customer');
            insert newOpportunityCreation;
            
        }
        
        catch(Exception ex){
            //without Rollback
        }
        
        acctList = [SELECT Name FROM Account WHERE ID=:newAcctCeation.Id];
        oppsList = [SELECT Name FROM Opportunity WHERE ID=:newOpportunityCreation.Id];
        consList = [SELECT Name FROM Contact WHERE ID=:newContactCreation.Id];
    }
    
    
    public void insertRecordsWithRollback(){
        
        showResult = true;
        operationName = 'Results with Savepoin and Rollback';
        Savepoint dbSavepoint = Database.setSavepoint();
        try{
            
            newAcctCeation = new Account(Name ='SavepointTest');
            insert newAcctCeation;
            
            newContactCreation = new Contact(FirstName='Savepoint',LastName='Test');
            insert newContactCreation;
            
            newOpportunityCreation = new Opportunity(Amount=234,StageName='Closed Won',CloseDate=System.today(),Type='New Customer'); //I want to fail this insertion because of that not passing opportunity name
            insert newOpportunityCreation;
            
        }
        catch(Exception ex){
            
            Database.rollback(dbSavepoint); //with save point
            
        }
        acctList = [SELECT Name FROM Account WHERE ID=:newAcctCeation.Id];
        oppsList = [SELECT Name FROM Opportunity WHERE ID=:newOpportunityCreation.Id];
        consList = [SELECT Name FROM Contact WHERE ID=:newContactCreation.Id];
        
    }
}