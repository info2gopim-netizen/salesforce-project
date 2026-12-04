trigger CourseTrigger on Course__c (before update,After update) {
    
    Switch on  Trigger.OperationType{
        WHEN BEFORE_UPDATE{
            
        }
        
        WHEN AFTER_UPDATE{
            
        }
        
    }
    
}