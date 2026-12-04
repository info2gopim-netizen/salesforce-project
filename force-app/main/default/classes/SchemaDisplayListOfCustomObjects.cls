public class SchemaDisplayListOfCustomObjects 
{
    public String nameObj {set;get;}
    public List<SelectOption> options {set;get;}
    public List<SelectOption> myOptions {set;get;}
    Map<String,Schema.SObjectType> myObj;
    
    public SchemaDisplayListOfCustomObjects()
    {
        options = new List<SelectOption>();
        myOptions = new List<SelectOption>();
        myObj = Schema.getGlobalDescribe();
        Set<String> keys = myObj.keySet();
        for(String s: keys)
        {
            if(myObj.get(s).getDescribe().isCustom())
            {
                SelectOption opt = new SelectOption(s,s);
                myOptions.add(opt);
            }
        }   
    }
    
    public PageReference show()
    {
        System.debug('Entered show'+ nameObj);
        if(nameObj != null )
        {
            System.debug('Entered cond'+nameObj);
            //   Schema.SObjectType ObjectSchema = myObj.get(nameObj);
            Map<String,Schema.SObjectField> myFields = myObj.get(nameObj).getDescribe().fields.getMap();
            System.debug('myFields'+myFields);
            Set<String> keys = myFields.keySet();
            for(String fvalue: keys)
            {
                SelectOption opt = new SelectOption(fvalue,fvalue);
                options.add(opt);
            }
        }
        return null;
    }
    
}