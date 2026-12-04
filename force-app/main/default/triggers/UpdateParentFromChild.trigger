trigger UpdateParentFromChild on Child_Object__c (before insert,after insert,after update,before update,after undelete,before delete) {
    
    List<Parent_Object__c> updateParentlist = new List<Parent_Object__c>();// This will hold the list of records to update from child to parent
    Set<ID> parentIds = new Set<Id>(); //this will hold the parentrecord ids from parent
    
    
    
    Switch on Trigger.OperationType{
        
        When AFTER_UPDATE,BEFORE_DELETE,AFTER_INSERT {
            
            /** Below Code is used to update TotalchildAmount__c of Parent from All Child Amount**/
            if(Trigger.New.size() > 0){
                System.debug('Trigger.New***'+Trigger.New);
                //List of parent ids.
                for(Child_Object__c chObj: Trigger.New){ 
                    parentIds.add(chObj.Parent_Object__c);
                }
                
            }
            try{
                
                //get parent object details
                Map<Id,Parent_Object__c> parentObj = new  Map<Id,Parent_Object__c>([SELECT Id,TotalChildsAmount__c FROM Parent_Object__c where Id IN:parentIds]);
                
                //get the list of child by using parent
                List<AggregateResult> sumOfChildamt = [SELECT Parent_Object__c,SUM(Child_Amount__c) chldamt FROM Child_Object__c WHERE Parent_Object__c IN:parentIds  GROUP BY Parent_Object__c ];
                
                if(sumOfChildamt.size()>0){
                    for(AggregateResult amt: sumOfChildamt){
                        
                        Parent_Object__c pobj = parentObj.get((ID)amt.get('Parent_Object__c'));
                        pobj.TotalChildsAmount__c = Integer.valueOf(amt.get('chldamt'));
                        updateParentlist.add(pobj);
                    }
                }           
                if(updateParentlist.size() > 0){
                    update updateParentlist;
                }
            }
            catch(Exception ex){
                System.debug('Exception is occured due to '+ ex.getMessage());
            }
            
        }
        
        When AFTER_UNDELETE
        {
            /** Below Code is used to update TotalchildAmount__c of Parent from All Child Amount**/
            if(Trigger.New.size() > 0){
                System.debug('Trigger.New***'+Trigger.New);
                //List of parent ids.
                for(Child_Object__c chObj: Trigger.New){ 
                    parentIds.add(chObj.Parent_Object__c);
                }
                
            }
            
            List<Parent_Object__c> listToUpdate = new List<Parent_Object__c>();
            if(Trigger.New.size() > 0){
                
                for(Parent_Object__c parentObj: [SELECT Id,TotalChildCountFromTrigger__c,(SELECT Id FROM ChildObjects__r) FROM Parent_Object__c WHERE ID IN:parentIds ]){
                    Integer childCount = parentObj.ChildObjects__r.size();
                    listToUpdate.add(new Parent_Object__c(Id=parentObj.Id,TotalChildCountFromTrigger__c=childCount)); 
                }
            }
            
            if(!listToUpdate.isEmpty()){
                update listToUpdate;
            }
            
        }
    }
    
}