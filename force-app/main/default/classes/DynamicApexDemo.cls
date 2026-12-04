public class DynamicApexDemo {
    
    public SObject getNewSobjectAndInsertRecord(String objName)
    {
        Map<String,Schema.SObjectType> objType = Schema.getGlobalDescribe();
        Schema.SObjectType st = objType.get(objName);
        SObject obj = st.newSObject();
        if( objName == 'Account')
        {
            obj.put('Name', 'Dynamica Object Record');
            insert obj;
            System.debug('AccountId>>>'+ obj.ID);
        }
        
        return obj;
    }
    
    public SObject getNewSobject(String t)
    {
        
        // Call global describe to get the map of string to token.
        Map<String, Schema.SObjectType> gd = Schema.getGlobalDescribe();
        
        // Get the token for the sobject based on the type.
        Schema.SObjectType st = gd.get(t);
        
        // Instantiate the sobject from the token.
        Sobject s = st.newSobject();
        
        return s;
    }
    
    public static void getRecordTypeId(){
        Map<String, Schema.SObjectType> m  = Schema.getGlobalDescribe() ;
        Schema.SObjectType s = m.get('API_Name_Of_SObject') ;
        Schema.DescribeSObjectResult cfrSchema = s.getDescribe() ;
        Map<String,Schema.RecordTypeInfo> RecordTypeInfo = cfrSchema.getRecordTypeInfosByName();
        Id rtId = RecordTypeInfo.get('Record Type Name').getRecordTypeId();
        //Schema.SObjectType.Object_API_Name__c.getRecordTypeInfosByName().get('recordtype name').getRecordTypeId()
    }
    
    /** Below method is used to get the required field names from object**/
    
    public static void getManadatoryFieldsFromObject(){
        
        Map<String,Schema.SObjectType> sobjType = Schema.getGlobalDescribe();
        Schema.SObjectType objDetails = sobjType.get('Opportunity');
        Schema.DescribeSObjectResult objRslt = objDetails.getDescribe();
        Map<String,Schema.SObjectField> fieldsMap = objRslt.fields.getMap();
        for(String fielname: fieldsMap.keySet()){
            
            Schema.DescribeFieldResult fieldRslt = fieldsMap.get(fielname).getDescribe();
            if(fieldRslt.isCreateable() && !fieldRslt.isDefaultedOnCreate() && !fieldRslt.isNillable()){
                System.debug('Required Field Name From Object is *** '+ fieldRslt.getLocalName());
            }
            
        }
        
        
    }
}
/**
DynamicallyObjectCreation.getNewSobjectAndInsertRecord('Account');
*/