public class SendVFEmailTemplateController {
    EmailTemplate et;
    public SendVFEmailTemplateController(){
        
    }
    
    public void sendAccountCases(){
        et = [select Id, Name from EmailTemplate where DeveloperName = 'VF_GetRelatedCasesForAccount'];
        Messaging.SingleEmailMessage semail = new Messaging.SingleEmailMessage ();
        semail.setTargetObjectId('0030o00003q7FzkAAE');
        semail.setTemplateId(et.Id);
        semail.setWhatId('0010o00002DlYeSAAV');
        Messaging.sendEmail(new Messaging.SingleEmailMessage[] {semail});
    }
    
    public void sendFeeDetails(){
        et = [select Id, Name from EmailTemplate where DeveloperName = 'Student_Fees_Details_Using_Component'];
        Messaging.SingleEmailMessage semail = new Messaging.SingleEmailMessage ();
        semail.setTargetObjectId('0030o00003q7FzkAAE');
      //  msg.setSaveAsActivity(false);
        semail.setTemplateId(et.Id);
        semail.setWhatId('a020o00000yO04oAAC');
        Messaging.sendEmail(new Messaging.SingleEmailMessage[] {semail});        
    }
}