trigger AccountTriggerTwo on Account (before insert, after insert, before update, after update, before delete, after delete, after undelete) {

    if (Trigger.isBefore && Trigger.isInsert) {
        System.debug(LoggingLevel.DEBUG, 'TRIGGER: Before Insert Started');
        AccountTriggerHandlerTwo.handleBeforeInsert(Trigger.new);
    }

    if (Trigger.isAfter && Trigger.isInsert) {
        System.debug(LoggingLevel.DEBUG, 'TRIGGER: After Insert Started');
        AccountTriggerHandlerTwo.handleAfterInsert(Trigger.new);
    }

    if (Trigger.isBefore && Trigger.isUpdate) {
        System.debug(LoggingLevel.DEBUG, 'TRIGGER: Before Update Started');
        AccountTriggerHandlerTwo.handleBeforeUpdate(Trigger.new, Trigger.oldMap);
    }

    if (Trigger.isAfter && Trigger.isUpdate) {
        System.debug(LoggingLevel.DEBUG, 'TRIGGER: After Update Started');
        AccountTriggerHandlerTwo.handleAfterUpdate(Trigger.new, Trigger.oldMap);
    }

    if (Trigger.isBefore && Trigger.isDelete) {
        System.debug(LoggingLevel.DEBUG, 'TRIGGER: Before Delete Started');
        AccountTriggerHandlerTwo.handleBeforeDelete(Trigger.old);
    }

    if (Trigger.isAfter && Trigger.isDelete) {
        System.debug(LoggingLevel.DEBUG, 'TRIGGER: After Delete Started');
        AccountTriggerHandlerTwo.handleAfterDelete(Trigger.old);
    }

    if (Trigger.isAfter && Trigger.isUndelete) {
        System.debug(LoggingLevel.DEBUG, 'TRIGGER: After Undelete Started');
        AccountTriggerHandlerTwo.handleAfterUndelete(Trigger.new);
    }
}