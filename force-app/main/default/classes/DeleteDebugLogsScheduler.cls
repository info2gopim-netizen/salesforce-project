global class DeleteDebugLogsScheduler implements Schedulable {
    
    global void execute(SchedulableContext contxt)
    {
        DeleteDebugLogs_Demo logsObj = new DeleteDebugLogs_Demo();
        if(logsObj!=null)
        {
            Database.executeBatch(logsObj,1);
        }
        
    }
    
}