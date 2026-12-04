public class SchemaChildRelationship
{
    public List<SelectOption> options {set;get;}
    
    public  SchemaChildRelationship()
    {
        options = new List<SelectOption>();
        Schema.DescribeSObjectResult res = Position__c.SObjectType.getDescribe();
        List<Schema.ChildRelationship> cr = res.getChildRelationships();
        
        for(Schema.ChildRelationship scr: cr)
        {
            String name = ''+scr.getChildSObject();
            SelectOption itm = new SelectOption(name,name);
            options.add(itm);
            System.debug('Select Label'+ itm.getLabel());
        }
    }
    
}