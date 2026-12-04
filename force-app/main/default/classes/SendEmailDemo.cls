public class SendEmailDemo {
    
    /**Use Organization-Wide Address in Apex
In apex, We use the organization-wide address to replace the sender name and Id (from email address name and email-Id). By default salesforce, email messaging class used 
logged in user email address and name to send email, so in many scenarios, we have replaced this default functionality by using Salesforce organization-wide address.
Note: Only verified organization-wide email addresses can be used in Apex email messaging class. */
    public static void SendEmail() {  
        
        List<Messaging.SingleEmailMessage> lstMail=new List<Messaging.SingleEmailMessage>();
        // Query from Organization-Wide Email Address       
        List<OrgWideEmailAddress> lstEmailAddress=[select Id from OrgWideEmailAddress WHERE Address='gopimarri89@gmail.com'];
        Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();   
        String[] toAddresses = new String[] {'info2gopim@gmail.com'}; 
        mail.setToAddresses(toAddresses);
        // Set Organization-Wide Email Address Id
        mail.setOrgWideEmailAddressId(lstEmailAddress[0].Id); 
        mail.setSubject('SalesforceScool'); 
        mail.setBccSender(false); 
        mail.setUseSignature(false); 
        mail.setHtmlBody('This email is for testing purpose of Organization-Wide Email Address');
        lstMail.add(mail);        
        if(lstMail.size()>0){
            Messaging.SendEmailResult[] results = Messaging.sendEmail(lstMail);
            if (results[0].success) {
                System.debug('The email was sent successfully.');                
            } 
            else {
                System.debug('The email failed to send: ' + results[0].errors[0].message);                
            }           
        }
        else{
            System.debug('No Record Found');
        }
    }
}
/** SendEmailDemo.SendEmail();**/