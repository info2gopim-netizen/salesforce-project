trigger AccountTrigger on Account (before insert, before update,before delete, after insert, after update, after delete,after undelete) {         
    
    
    switch on Trigger.operationType {
        
        when BEFORE_INSERT {
            //Invoke before insert trigger handler
             for(Account acct: Trigger.New){
                acct.Industry = 'Energy';
            }
            system.debug('Before Insert'+ Trigger.New);
           // AccountTriggerHandler.onBeforeInsert(Trigger.new, null, Trigger.newMap, null);
        }
        when AFTER_INSERT {
            System.debug(Trigger.OperationType +' ---> '+Trigger.isInsert+'--->'+Trigger.isAfter);
            AccountTriggerHandler.onAfterInsert(Trigger.new, Trigger.old, Trigger.newMap, null);
            //Invoke after insert trigger handler
            system.debug('After Insert');
        }
        when BEFORE_UPDATE {
            System.debug(Trigger.OperationType +' ---> '+Trigger.isBefore+'--->'+Trigger.isUpdate);
            AccountTriggerHandler.onBeforeUpdate(Trigger.new, Trigger.old, Trigger.newMap, null);
            //Invoke before update trigger handler
            system.debug('Before Update');
        }
        when AFTER_UPDATE {
            System.debug(Trigger.OperationType +' ---> '+Trigger.isAfter+'--->'+Trigger.isUpdate);
            AccountTriggerHandler.onAfterUpdate(Trigger.new, Trigger.old, Trigger.newMap, null);
            //Invoke after update trigger handler
            system.debug('After Update');
        }
        when BEFORE_DELETE {
            AccountTriggerHandler.onBeforeDelete(Trigger.new, Trigger.old, Trigger.newMap, null);
            //Invoke before delete trigger handler
            system.debug('Before Delete');
        }
        when AFTER_DELETE {
            AccountTriggerHandler.onAfterDelete(null, Trigger.old, null, null);
            //Invoke after delete trigger handler
            system.debug('After Delete');
        }
        when AFTER_UNDELETE {
            AccountTriggerHandler.onAfterUnDelete(Trigger.new, null, Trigger.newMap, null);
            //Invoke after undelete trigger handler
            system.debug('After Undelete');
        }
        
    }
}