/*********************************************************************************************
* @ClassName 				: DeleteRecordsSchedular
* @Description 				: schedular classe for Renown_CPQ_DeleteRecordsBatch
* @Reason for Class Sharing : None 
* @Author 					: PwC
* @RevisionHistory 			: 
* @Version          Date              Changes made 
   ver-01			09-July-2021	  Initial Draft
***********************************************************************************************/
global class DeleteRecordsSchedular implements Schedulable{
    global void execute(SchedulableContext ctx){
        Database.executeBatch(new DeleteRecordsBatch());
    }
}