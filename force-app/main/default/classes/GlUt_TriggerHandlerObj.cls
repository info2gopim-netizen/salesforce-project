/************************************************************************************************************
@description   
    This is the properties class for parameters passed between a trigger and trigger handler class.
**************************************************************************************************************/
public class GlUt_TriggerHandlerObj {
    
    // Trigger context properties
    public String TriggerObject { get; set; }
    public Boolean IsBefore { get; set; }
    public Boolean IsDelete { get; set; }
    public Boolean IsAfter { get; set; }
    public Boolean IsInsert { get; set; }
    public Boolean IsUpdate { get; set; }
    public Boolean IsExecuting { get; set; }
    public List<SObject> newlist { get; set; }
    public Map<Id, SObject> newmap { get; set; }
    public List<SObject> oldlist { get; set; }
    public Map<Id, SObject> oldmap { get; set; }
}