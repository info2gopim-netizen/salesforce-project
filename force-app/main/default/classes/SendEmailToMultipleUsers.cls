public class SendEmailToMultipleUsers {
    
    static List<Messaging.SingleEmailMessage> PrepareEmailListData(Set<Id> proceedInvs){
        
        List<Messaging.SingleEmailMessage> mails = new List<Messaging.SingleEmailMessage>();
        return mails;
    }
    //method to send mail to a list of users
    public static void DispatchEmail() {
        List<Messaging.SingleEmailMessage> lstMails = new List<Messaging.SingleEmailMessage>();
        List<Messaging.SingleEmailMessage> secondlstMails = new List<Messaging.SingleEmailMessage>();
        for(Integer i=0 ; i<=10; i++) {
            Messaging.SingleEmailMessage message = getEmail();       
            //Construct the email message here by populating the values such as body, subject
            //Adding emails to the list       
            lstMails.add(message);
            secondlstMails.add(getEmail());
        }  
        System.debug('lstMails '+ lstMails);
        System.debug('secondlstMails '+ secondlstMails);
        //Sending the email list in a single call.
        Messaging.sendEmail(lstMails);
    }
    
    
    public static Messaging.SingleEmailMessage getEmail() {
        Messaging.SingleEmailMessage mailMessage = new Messaging.SingleEmailMessage();
        OrgWideEmailAddress[] owea = [select Id from OrgWideEmailAddress where Address = 'doNotReply@gm.com'];
        if ( owea.size() > 0 ) {
            mailMessage.setOrgWideEmailAddressId(owea.get(0).Id);
        }
        mailMessage.setSaveAsActivity(false);
        return mailMessage;
    }    
    
    //method to send mail to a list of users
    public static void DispatchEmailFinalList() {
        
        List<Messaging.SingleEmailMessage> finalMailList = new List<Messaging.SingleEmailMessage>();
        for(Integer i=0 ; i<=10; i++) {   
            List<Messaging.SingleEmailMessage> methodList = getEmailList(i);
            System.debug('methodList '+ methodList);
            if(methodList.size() > 0){
                for(Messaging.SingleEmailMessage singEmailMsg: methodList){
                    finalMailList.add(singEmailMsg);
                }
                methodList.clear();
            }
        }  
        
        System.debug('secondlstMails '+  JSON.serialize(finalMailList));
    }
    
    public static List<Messaging.SingleEmailMessage> getEmailList(Integer numberVal) {
        List<Messaging.SingleEmailMessage> lstMails = new List<Messaging.SingleEmailMessage>();
        Messaging.SingleEmailMessage mailMessage = new Messaging.SingleEmailMessage();
        OrgWideEmailAddress[] owea = [select Id from OrgWideEmailAddress where Address = 'doNotReply@gm.com'];
        if ( owea.size() > 0 ) {
            mailMessage.setOrgWideEmailAddressId(owea.get(0).Id);
        }
        mailMessage.setSaveAsActivity(false);
        mailMessage.setSubject('Subj-'+numberVal);
        lstMails.add(mailMessage);
        return lstMails;
    }
}