/************************************************************************************
* @ClassName          :   DeleteRecordsBatch
* @Description        :   This class deletes records of multiple objects
* @author             :   PwC Team
* @LastmodifiedBy     :     
* @RevisionHistory    :
* @Version          Date              Changes made
* 1.0               Sep 3 2021       Initial version
************************************************************************************/
public class DeleteRecordsBatch implements Database.Batchable<SObject>, Database.Stateful{
    
    Integer objectCount;
    
    //Account Record types
    public static final String IFP_ACCOUNT_RECORD_TYPE = 'Renown_CPQ_IndividualAndFamily';
    public static final String SCP_ACCOUNT_RECORD_TYPE = 'Renown_CPQ_Medicare';
    public static final String SG_ACCOUNT_RECORD_TYPE = 'Renown_CPQ_SmallGroup';
    public static final String SG_ACCOUNT_AHP_RECORD_TYPE = 'Renown_CPQ_SmallGroupAHP';
    
    //Census Record types
    public static final String IFP_CENSUS_RECORD_TYPE = 'Renown_CPQ_Census_Individual';
    public static final String SG_CENSUS_RECORD_TYPE = 'SmallGroup';
    public static final String SG_CENSUS_AHP_RECORD_TYPE = 'Renown_CPQ_AHPCensus';
    
    public DeleteRecordsBatch(){
        objectCount = 1;
    }
    
    public DeleteRecordsBatch(Integer increment){
        objectCount = increment;
    }
    
    /********************************************************************************************************************
@Description : This method queries multiple objects whose created date is greater than a month old based on count value.
@Author 	 : PwC-
@Params 	 : Database.BatchableContext bc
@Return 	 : void
*********************************************************************************************************************/
    public Database.QueryLocator start(Database.BatchableContext bc){
        
        String query, query2;
        Date thirtyDaysOldDate = system.today().adddays(-30);
        Set<Id> setPortalContactIds = new Set<Id>();
        Set<Id> setAccIdsNotToBeDeleted = new Set<Id>();
        Set<Id> setAccIdsToBeDeleted = new Set<Id>();
        
       Set<String> accountRecordTypes = new Set<String>{IFP_ACCOUNT_RECORD_TYPE,SCP_ACCOUNT_RECORD_TYPE,SG_ACCOUNT_RECORD_TYPE,SG_ACCOUNT_AHP_RECORD_TYPE};
          /*   Set<String> quoteRecordTypes = new Set<String>{Renown_CPQ_Constants.SG_QUOTE_RECORD_TYPE, Renown_CPQ_Constants.SG_AHP_QUOTE_RECORD_TYPE};
                Set<String> censusRecordTypes = new Set<String>{IFP_CENSUS_RECORD_TYPE, SG_CENSUS_RECORD_TYPE, SG_CENSUS_AHP_RECORD_TYPE}; */
                    
                    //Querying the users who are community users and have an associated contact record.
                    List<User> externalUserList = [SELECT Id, ContactId FROM User WHERE ContactId <> null];
        if(!externalUserList.isEmpty()){
            for(User usr : externalUserList){
                setPortalContactIds.add(usr.ContactId);
            }
        }
        
        if(!setPortalContactIds.isEmpty()){
            List<Contact> contactList = [SELECT Id, AccountId FROM Contact WHERE Id IN : setPortalContactIds];    
            if(!contactList.isEmpty()){
                for(Contact con : contactList){
                    setAccIdsNotToBeDeleted.add(con.AccountId);
                }
            }
        }
        List<Account> accListToBeDeleted = [SELECT Id, Name,/* RecordType.DeveloperName,*/ CreatedDate FROM Account 
                                            WHERE CreatedDate <=:thirtyDaysOldDate 
                                            AND /*RecordType.DeveloperName IN : accountRecordTypes 
                                            AND*/ Id NOT IN : setAccIdsNotToBeDeleted];
        if(!accListToBeDeleted.isEmpty()){
            for(Account acc : accListToBeDeleted){
                setAccIdsToBeDeleted.add(acc.Id);
            }
        }
        
        query = 'SELECT Id, RecordType.DeveloperName, CreatedDate ';   
        query2 = 'SELECT Id, CreatedDate ';   
        
        if(!setAccIdsToBeDeleted.isEmpty()){
            if(objectCount == 1){
                query += 'FROM Contract WHERE AccountId IN : setAccIdsToBeDeleted';  
            }else if(objectCount == 2){
                query += 'FROM Opportunity WHERE AccountId IN : setAccIdsToBeDeleted';
            }else if(objectCount == 3){
                query += 'FROM Case WHERE AccountId IN : setAccIdsToBeDeleted';
            }else if(objectCount == 4){
                query += 'FROM Quote WHERE CreatedDate <=:thirtyDaysOldDate AND RecordType.DeveloperName IN : quoteRecordTypes';
            }else if(objectCount == 5){
                query += 'FROM vlocity_ins__GroupCensus__c WHERE CreatedDate <=:thirtyDaysOldDate AND RecordType.DeveloperName IN : censusRecordTypes';
            }else if(objectCount == 6){
                query2 += 'FROM vlocity_ins__VlocityErrorLogEntry__c WHERE CreatedDate <=:thirtyDaysOldDate';
            }else if(objectCount == 7){
                query += 'FROM Account WHERE CreatedDate <=:thirtyDaysOldDate AND RecordType.DeveloperName IN : accountRecordTypes AND Id NOT IN : accListNotToBeDeleted';
            }else{
                query = 'SELECT Id,BodyLength, ContentType, Name, ParentId, CreatedDate FROM Attachment WHERE CreatedDate <=:thirtyDaysOldDate';
            }
        }
        system.debug('@@@@@@@@@query:'+query);
        return database.getQueryLocator(query);
    }
    
    /********************************************************************************************************************
@Description : This method is used to deletes records of multiple objects
@Author 	 : PwC
@Params 	 : Database.BatchableContext bc, List<Contracts> 
@Return 	 : void
*********************************************************************************************************************/
    public void execute(Database.BatchableContext bc, List<sObject> objectsToDelete){
        if(!objectsToDelete.isEmpty()){
            Database.DeleteResult[] deletedRecords = Database.delete(objectsToDelete, true);
        }
    }
    /********************************************************************************************************************
@Description : This method is used to increment the count.
@Author 	 : PwC
@Params 	 : Database.BatchableContext bc, List<Contracts> 
@Return 	 : void
*********************************************************************************************************************/    
    public void finish(Database.BatchableContext bc){
        DeleteRecordsBatch newObject = new DeleteRecordsBatch(objectCount + 1);
        Database.executeBatch(newObject, 200);
    }
}