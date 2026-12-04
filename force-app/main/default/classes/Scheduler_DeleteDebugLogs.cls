global class Scheduler_DeleteDebugLogs implements Schedulable
{
    //Now we can schedule this apex class by using Schedule Apex in Salesforce
    global void execute(SchedulableContext sc)
    {
        DeleteDebugLogs_Batch batchObj = new DeleteDebugLogs_Batch();
        Database.executeBatch(batchObj, 100);
    }

}