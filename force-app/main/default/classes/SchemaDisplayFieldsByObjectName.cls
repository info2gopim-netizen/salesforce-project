public class SchemaDisplayFieldsByObjectName 
{
    public List<SelectOption> objOptions {set;get;}
    public List<SelectOption> fieldOptions {set;get;}
    public String objName{set;get;}
    
    public SchemaDisplayFieldsByObjectName()
    {
        objOptions = new List<SelectOption>();
        fieldOptions = new List<SelectOption>();
        
        Map<String,Schema.SObjectType> objectDet = Schema.getGlobalDescribe();
        
        for(String objName : objectDet.keySet() )
        {
            if(objectDet.get(objName).getDescribe().isCustom())
            {
                SelectOption nameObj = new SelectOption(objName,objName);
                System.debug('Object Name is ==> '+ objName);
                objOptions.add(nameObj);
            }
            
        }
        
    }
    
    public PageReference searchByName()
    {
        Map<String,Schema.SObjectType> genObjs = Schema.getGlobalDescribe();
        Schema.SObjectType genObjType = genObjs.get(objName);
        Schema.DescribeSObjectResult genObjRes = genObjType.getDescribe();
        Map<String,Schema.SObjectField> genFields = genObjRes.fields.getMap();
        fieldOptions.clear();
        for(String fVal : genFields.keySet() )
        {
            SelectOption fname = new SelectOption(fVal,fVal);
            fieldOptions.add(fname);
            System.debug('Field Values are ==>'+ fVal);
        }
        return null;
    }
    
    public PageReference searchForMandatoryFields()
    {
        Map<String,Schema.SObjectType> genObjs = Schema.getGlobalDescribe();
        Schema.SObjectType genObjType = genObjs.get(objName);
        Schema.DescribeSObjectResult genObjRes = genObjType.getDescribe();
        Map<String,Schema.SObjectField> genFields = genObjRes.fields.getMap();fieldOptions.clear();
        for(String fname : genFields.keySet())
        {
            Schema.DescribeFieldResult desribeRes = genFields.get(fname).getDescribe();
            // System.debug('Field Details'+ desribeRes);
            if(desribeRes.isCreateable() && !desribeRes.isNillable() && !desribeRes.isDefaultedOnCreate())
            {
                SelectOption mandName = new SelectOption(desribeRes.getName(),desribeRes.getName());
                fieldOptions.add(mandName);
                System.debug('Mandatory Field Is ==>'+  desribeRes.getName());
                System.debug('Field Details'+ desribeRes);
            }
        }
        return null;
    }
    
    
}