public class Schema_ScenarioBasedMethods
{
    public static void getAllObjects()
    {
        Map<String,Schema.SObjectType> objectDet = Schema.getGlobalDescribe();
        
        for(String objName : objectDet.keySet() )
        {
            System.debug('Object Name is ==> '+ objName);
        }
    }
    
    public static void getListOfCustomObjects()
    {
        Map<String,Schema.SObjectType> objectDet = Schema.getGlobalDescribe();
        for(String objName : objectDet.keySet() )
        {
            if(objectDet.get(objName).getDescribe().isCustom())
            {
                System.debug('Custom Object Name is ==> '+ objName);
            }
        }
    }
    
    public static void getAllthFieldsOfSObject()
    {
        Map<String,Schema.SObjectType> objectDet = Schema.getGlobalDescribe();
        Schema.SObjectType accResult = objectDet.get('Apex_Custom_Log__C');
        Schema.DescribeSObjectResult accFields = accResult.getDescribe(); 
        System.debug('Employee Field values: '+ accFields);
        Map<String,Schema.SObjectField> accFlabel = accFields.fields.getMap();
        for(String fname : accFlabel.keySet() )
        {
            System.debug('Log API Details ==> '+ fname);
        }
    }
    
    public static void getChildRelationship()
    {
        Schema.DescribeSObjectResult res = Position__c.SObjectType.getDescribe();
        List<Schema.ChildRelationship> cr = res.getChildRelationships();
        for(Schema.ChildRelationship scr: cr)
        {
            String name = ''+scr.getChildSObject();
            System.debug('Child Object name is ==>'+ scr);
        }
    }
    
    public static void getSchemaFieldValues()
    {
        Schema.DescribeSObjectResult[] descResult = Schema.describeSObjects(new String[]{'Account','Contact'});
        Schema.DescribeSObjectResult res = Account.SObjectType.getDescribe();
        System.debug('Object Result is ==> '+res);
    }
    
    public static void getRequiredFieldsByObject()
    {
        Map<String,Schema.SObjectField> fields = Schema.SObjectType.Account.Fields.getMap();
        for(String fname : fields.keySet())
        {
            Schema.DescribeFieldResult desribeRes = fields.get(fname).getDescribe();
            // System.debug('Field Details'+ desribeRes);
            if(desribeRes.isCreateable() && !desribeRes.isNillable() && !desribeRes.isDefaultedOnCreate())
            {
                System.debug('Mandatory Field Is ==>'+  desribeRes.getName());
                System.debug('Field Details'+ desribeRes);
            }
        }
    }
    
    public static SObject createGenericObject(String objName)
    {
        //Call global describe to get the map of string to token.
        Map<String,Schema.SObjectType> objType = Schema.getGlobalDescribe();
        
        Schema.SObjectType objSchema = objType.get(objName);
        
        // Instantiate the sobject from the token.
        SObject s = objSchema.newSObject();
        
        return s;
    }
    
    public static List<Schema.FieldSetMember> readFieldSet(String fieldSetName, String ObjectName)
    {
        Map<String, Schema.SObjectType> GlobalDescribeMap = Schema.getGlobalDescribe(); 
        Schema.SObjectType SObjectTypeObj = GlobalDescribeMap.get(ObjectName);
        Schema.DescribeSObjectResult DescribeSObjectResultObj = SObjectTypeObj.getDescribe();
        
        //system.debug('====>' + DescribeSObjectResultObj.FieldSets.getMap().get(fieldSetName));
        
        Schema.FieldSet fieldSetObj = DescribeSObjectResultObj.FieldSets.getMap().get(fieldSetName);
        
        //List<Schema.FieldSetMember> fieldSetMemberList =  fieldSetObj.getFields();
        //system.debug('fieldSetMemberList ====>' + fieldSetMemberList);  
        return fieldSetObj.getFields(); 
    }  
    
    public static List<Schema.FieldSetMember> getFields() 
    {
        return SObjectType.Apex_Custom_Log__C.FieldSets.Apex_Custom_Log_FieldSet.getFields();
    }
}
/*
* 
* List<Schema.FieldSetMember> fieldSetMemberList =  Schema_ScenarioBasedMethods.readFieldSet('Apex_Custom_Log_FieldSet','Apex_Custom_Log__C');
for(Schema.FieldSetMember fieldSetMemberObj : fieldSetMemberList)
{
system.debug('API Name ====>' + fieldSetMemberObj.getFieldPath()); //api name
system.debug('Label ====>' + fieldSetMemberObj.getLabel());
system.debug('Required ====>' + fieldSetMemberObj.getRequired());
system.debug('DbRequired ====>' + fieldSetMemberObj.getDbRequired());
system.debug('Type ====>' + fieldSetMemberObj.getType());   //type - STRING,PICKLIST
}*/