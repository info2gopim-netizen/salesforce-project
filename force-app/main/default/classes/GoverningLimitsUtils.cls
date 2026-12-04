public class GoverningLimitsUtils
{
    
/*Error Message: GoverningLimits_DML.getTotalNumberofDMLStatements();
* Line: 12, Column: 1
System.LimitException: Too many DML statements: 151  */
    
    public static void getTotalNumberofDMLStatements()
    {
        Customer_Satisfaction_Survey__c csur = new Customer_Satisfaction_Survey__c(Name='Gopi Marri',Comments__c='Not at this time',Satisfaction__c='Satisfied',Service__c='Excellent');
        insert csur;
        
        for(Integer i=0;i<=150;i++)
        {
            Customer_Satisfaction_Survey__c cs = new Customer_Satisfaction_Survey__c(Name='Gopi Survery-'+i,Comments__c='Not at this time',Satisfaction__c='Satisfied',Service__c='Excellent');
            insert cs;
        }
        
    }
    
    //We rectify this type of error by using Bulkify operation.
    
    public static void solutionForTooManyDMLStatments()
    {
        List<Customer_Satisfaction_Survey__c> cslist = new  List<Customer_Satisfaction_Survey__c>();
        
        for(Integer i=0;i<=150;i++)
        {
            Customer_Satisfaction_Survey__c cs = new Customer_Satisfaction_Survey__c(Name='Gopi Survery-'+i,Comments__c='Not at this time',Satisfaction__c='Satisfied',Service__c='Excellent');
            cslist.add(cs);
        }
        insert cslist;
        
    }
    
      /*Error Message: GoverningLimit_SOQL.getTotalNumberofSOQLQueryStatements();
* Line: 15, Column: 1
System.LimitException: Too many SOQL queries: 101  */
    
    public static void getTotalNumberofSOQLQueryStatements()
    {
        Customer_Satisfaction_Survey__c csur = [select Name from Customer_Satisfaction_Survey__c limit 1]; //1 soql statement
        List<Account> accs = [select Name,Industry,website from Account limit 5];//1 soql statement
        
        //99 soql statement
        for(Integer i=0;i<=99;i++)
        {
            Contact a = [select Name,FirstName from Contact limit 1];
        }
        
    }
    
    //We rectify this type of error by using Bulkify operation.
    
    public static void solutionForTooManySOQLQueries()
    {
         Map<Id,Account> accsMap = new  Map<Id,Account>([select Name,Industry,website from Account limit 10]);
        
    }
       /*Error Message: GoverningLimit_DMLRows.getTotalNumberofDMLrows();
Line: 21, Column: 1
System.LimitException: Too many DML rows: 10001  */
    
    public static void getTotalNumberofDMLrows()
    {
        
        Customer_Satisfaction_Survey__c csur = new Customer_Satisfaction_Survey__c(Name='Gopi Marri',Comments__c='Not at this time',Satisfaction__c='Satisfied',Service__c='Excellent');
        insert csur; //1 Row
        
        
        List<Customer_Satisfaction_Survey__c> cslist = new  List<Customer_Satisfaction_Survey__c>();
        //10000 DML Rows
        for(Integer i=0;i<=10000;i++)
        {
            Customer_Satisfaction_Survey__c cs = new Customer_Satisfaction_Survey__c(Name='Gopi Survery-'+i,Comments__c='Not at this time',Satisfaction__c='Satisfied',Service__c='Excellent');
            cslist.add(cs);
        }
        insert cslist;
    }
    
    public static void rectifyTooManyDMLRows()
    {
        // If we want to do DML operations to more than 10000 records at a time, we have to call a batch class from the current class to handle it separately.
    }
    
}