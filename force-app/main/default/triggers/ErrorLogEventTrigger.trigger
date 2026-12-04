trigger ErrorLogEventTrigger on Error_Log_Event__e (after insert) {
    GenericErrorLoggingUtil.persistEvents(Trigger.new);
}