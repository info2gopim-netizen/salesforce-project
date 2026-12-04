public class Apex8_SOQLDemo {
    
    private static FINAL String stdName = 'Raju';
    //How can you lock record using SOQL so that it cannot be modified by other user
    public  static void lockTheRecord()
    {
        Account[] accts = [SELECT id,Name,Industry FROM Account LIMIT2 FOR UPDATE];
        accts[0].Industry = 'Hospitality';
        update accts;
        system.debug('update>>>'+accts);
    }
    
    public static void soqlQueryDemo1(){
        
        List<Account> accts = [SELECT Name,Phone,numberofemployees from Account WHERE Name like 'U%' and NumberOFEmployees >0 order by NumberOFEmployees DESC LIMIT 10];
        System.debug('List Of Accounts***'+ accts);
    }
    
    //Accessing Variables in SOQL Queries
    
    public static void readWhereCondtionValue(String stdName)
    {
        Student__c stdObj = [SELECT Name__c,Email__c,DOB__c FROM Student__c WHERE Name__c=:stdName LIMIT 1];
        System.debug('Student Result***'+stdObj); 
    }
    
    public static void retreiveFirstValueFromSOQL(){
        
        Integer numbEmp = [SELECT Name,Phone,numberofemployees from Account WHERE numberofemployees <> NULL][0].NumberOfEmployees;
        System.debug('NumberOfEmployees count***'+ numbEmp);
    }
    
    //Querying Related Records Child to Parent
    public static void accessingRecordsFromChildToParent()
    {
        List<Student__c> listStds = [select name,Course__r.Course_Name__c from Student__c];
        
        Contact[] cts = [SELECT Account.Name FROM Contact 
                         WHERE FirstName = 'Carol' AND LastName='Ruiz'];
        Contact carol = cts[0];
        String acctName = carol.Account.Name;
        System.debug('Carol\'s account name is ' + acctName);
    }
    
    //Accessing relationship records Parent to Child
    public static void accessingRecordsFromParentToChild()
    {
        List<Course__c> listCourses = [SELECT Course_Name__c,(SELECT Name,Email__c FROM Teachers__r)  FROM Course__c];
        
        Account[] acctsWithContacts = [SELECT Name, (SELECT FirstName,LastName FROM Contacts)
                                       FROM Account 
                                       WHERE Name = 'SFDC Computing'];
        // Get child records
        Contact[] cts = acctsWithContacts[0].Contacts;
        System.debug('Name of first associated contact: ' 
                     + cts[0].FirstName + ', ' + cts[0].LastName);
    }
    
    //Aggregate Demo
    public static void aggregateFunctionDemo(){
        
        List<AggregateResult> aggrObj = [SELECT LeadSource, COUNT(Name) cnt FROM Lead GROUP BY LeadSource HAVING COUNT(NAME)>3 and LeadSource ='Phone Inquiry'];
        System.debug('Lead Aggregate result>>> '+aggrObj);
        
        //below query using alias and without alias
        List<AggregateResult> listOpt = [SELECT Name, MAX(Amount) maxamt, MIN(Amount) FROM Opportunity GROUP BY Name];
        System.debug('Opportunity Aggregate result>>> '+listOpt);
        
        //read Aggregate result using for loop
        for(AggregateResult optrecd: listOpt){
            
            System.debug('Opportunity Details  '+ optrecd.get('Name')+' Max Amount>> '+optrecd.get('maxamt')+' Minimum Amount>>> '+optrecd.get('expr0'));
            
        }
        
    }
    
}