public class Apex9_SOSLDemo {
    
    public static void SOSLDemoWithAllFields()
    {
        //get the matching names from different objects
        List<List<SObject>> listObjResult = [FIND 'Gopi' IN ALL FIELDS RETURNING Student__c(Name__c,DOB__c),Account(Name,Industry,Phone),Contact(FirstName,LastName,Phone)];
        List<Student__c> listStd = ((List<Student__c>)listObjResult[0]);
        List<Account> acctList = (List<Account>)listObjResult[1];
        System.debug('Studnet Result**>>'+listStd);
        System.debug('Account Result**>>'+acctList);
        //Loop Each account record
        For(Account acct: acctList)
        {
            System.debug('Search Account details*****'+acct.Name);
        }
    }
    
    
    //How to pass dynamically serach text
    public static List<List<SObject>> SOSLDemoWithDynamicSearch(String searchText)
    {        
        List<List<sobject>> listObjResult;
        if(searchText != null)
        {
            listObjResult = [FIND :searchText IN ALL FIELDS RETURNING Student__c(Name__c,DOB__c),Account(Name,Industry,Phone),Contact(FirstName,LastName,Phone ORDER BY FirstName LIMIT 3)];   
        }
        else
        {
            // listObjResult = [FIND {"Gopi" OR "Marri"} IN Name Fields RETURNING lead(name, phone), contact(name, phone)];
            listObjResult = [FIND '"Gopi" OR "Marri"' IN ALL Fields RETURNING Opportunity(Name WHERE Amount>0),Contact(Name,Phone)];
        }
        
        return listObjResult;
    }
    
    //Search with single feild
    public static void soslDemoWithSingleName(String dynamicText)
    {
        String dynamicQuery = 'FIND \''+dynamicText+'\' IN Name Fields RETURNING contact(Name,phone,FirstName) Where createddate = THIS_FISCAL_QUARTER';
        List<List<SObject>> listObjs = Search.query(dynamicQuery);
        Contact[] consList = (Contact[])listObjs[0];
        System.debug('consList>>>'+consList);
    }
    
    //Read dynamically records from SOSL response.
    
    public static void readSOSLqueryResult(){
        
        List<Contact> listCons = new List<Contact>();
        List<Lead> listleads = new List<Lead>();
        List<Account> listAccts = new List<Account>();
        
        List<List<SObject>> resltSObj = [FIND '650' IN Phone FIELDS RETURNING Contact(Id,Phone,FirstName,LastName),Account(Id,Phone,Name),Lead(Id,Phone,FirstName,LastName)];
        
        if(resltSObj.size() > 0){
            //Looping each object
            for(List<sobject> listobj : resltSObj){
                
                //Looping each object records
                for(Integer i=0;i<listobj.size();i++){
                    //Storing into generic record types
                    SObject record = listobj[i];
                    //Comparing each record object type to corrosponding object
                    if(record.getSObjectType() == Contact.sObjectType){
                        listCons.add((Contact)record);
                    }
                    else if (record.getSObjectType() == Account.sObjectType){
                        listAccts.add((Account)record);
                    }
                    else if (record.getSObjectType() == Lead.sObjectType){
                        listleads.add((Lead)record);
                    }
                    
                }
                
            }
        }
      /*  System.debug('ResultObj**'+ resltSObj.size());
        SObject[] listRecords = (List<SObject>)resltSObj[0];
        SObject[] listRecords2 = (List<SObject>)resltSObj[1];
        SObject[] listRecords3 = (List<SObject>)resltSObj[2];
        if(listRecords.size() > 0){
            
            for(Integer i=0;i<listRecords.size();i++){
                
                SObject record = listRecords[i];
                if(record.getSObjectType() == Contact.sObjectType){
                    listCons.add((Contact)record);
                }
                else if (record.getSObjectType() == Account.sObjectType){
                    listAccts.add((Account)record);
                }
                else if (record.getSObjectType() == Lead.sObjectType){
                    listleads.add((Lead)record);
                }
                
            }
        }*/
        
        system.debug('Leads List**'+listleads+'\n Accounts**'+listAccts+'\n Contacts**'+ listCons);
        
    }
    
    Public void soslDemo_method(){
        List<Opportunity> optyList = New List<Opportunity>();
        List<Lead> leaList = New List<Lead>();
        List<Contact> conList = New List<contact>();
        List<Account> accList = New List<account>();
        List<List <sObject>> searchList = [FIND 'test' IN ALL FIELDS RETURNING  Account (Id,Name,type),Contact(name,email),Opportunity(name,StageName),Lead(company,name,status) ];
        
        for(List<sobject> listobj : searchList){
            
            for(sobject sobjrec: listobj){
                system.debug('sobject records:'+ sobjrec);
            }
            
        }
        
        
        
        accList = ((List<Account>)searchList[0]);
        conList  = ((List<contact>)searchList[1]);
        optyList = ((List<Opportunity>)searchList[2]);
        leaList  = ((List<Lead>)searchList[3]);
        List<SObject> listsobj = new List<SObject>();
        
    }
    
}