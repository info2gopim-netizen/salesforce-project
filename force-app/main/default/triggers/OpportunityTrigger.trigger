trigger OpportunityTrigger on Opportunity (before insert,before update,after insert,after update,before delete,after delete,after undelete) {
    
    
    Switch on Trigger.OperationType{
        
        When AFTER_UPDATE
        {
            //Below method is used to calculate sum of all the opportunnities and update to account Opportunity Sum amount
          //  OpportunityTriggerHandler.rollupSummaryDemoUsingTrigger(Trigger.New);
            System.debug('AFTER_UPDATE Trigger.NewMap()>>>'+ Trigger.NewMap);
            System.debug('AFTER_UPDATE Trigger.OldMap()>>>'+ Trigger.OldMap);
        }
        When AFTER_INSERT
        {
            OpportunityTriggerHandler.RollupSummaryOnOppsToAccountMethod2(Trigger.New);
            System.debug('AFTER_INSERT Trigger.NewMap()>>>'+ Trigger.NewMap);
            System.debug('AFTER_INSERT Trigger.OldMap()>>>'+ Trigger.OldMap);
            
        }
        When BEFORE_INSERT
        {
            System.debug('BEFORE_INSERT Trigger.NewMap()>>>'+ Trigger.NewMap);
            System.debug('BEFORE_INSERT Trigger.OldMap()>>>'+ Trigger.OldMap);
            
        }
        When BEFORE_UPDATE
        {
            System.debug('BEFORE_UPDATE Trigger.NewMap()>>>'+ Trigger.NewMap);
            System.debug('BEFORE_UPDATE Trigger.OldMap()>>>'+ Trigger.OldMap);
        }
        When BEFORE_DELETE
        {
            System.debug('BEFORE_DELETE Trigger.NewMap()>>>'+ Trigger.NewMap);
            System.debug('BEFORE_DELETE Trigger.OldMap()>>>'+ Trigger.OldMap);
        }
        When AFTER_DELETE
        {
            System.debug('AFTER_DELETE Trigger.NewMap()>>>'+ Trigger.NewMap);
            System.debug('AFTER_DELETE Trigger.OldMap()>>>'+ Trigger.OldMap);
        }
        When AFTER_UNDELETE{
            System.debug('AFTER_UNDELETE Trigger.NewMap()>>>'+ Trigger.NewMap);
            System.debug('AFTER_UNDELETE Trigger.OldMap()>>>'+ Trigger.OldMap);
        }
    }
    
    
    
}