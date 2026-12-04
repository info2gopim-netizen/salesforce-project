public class SendEmailExample {
    
    public void sendEmail()
    {
        Messaging.SingleEmailMessage emailMessge = new Messaging.SingleEmailMessage();
        String [] toAddress = new String[]{'gopimarri89@gmail.com','m.gopi666@gmail.com'};
        emailMessge.setToAddresses(toAddress);
        emailMessge.setBccAddresses(toAddress);
        emailMessge.setSubject('Welcome to Salesforce Email Message.');
        emailMessge.setPlainTextBody('Hi, \nWelcome to Salesforce');
        emailMessge.setHtmlBody('<h1>Click Here to Register</h1>');
        List<Messaging.SingleEmailMessage> message = new List<Messaging.SingleEmailMessage>{emailMessge};
        Messaging.SendEmailResult[] results =  Messaging.sendEmail(message); 
        
        if (results[0].success) {
            System.debug('The email was sent successfully.');
        } 
        else 
        {
             System.debug('The following errors occurred: ' + results[0].getErrors());
            System.debug('The email failed to send: '+ results[0].errors[0].message);
        }
    }
    
    /*
     * Sending Email
     * Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
        String[] toAddresses = new String[]{'gopimarri89@gmail.com'};
        mail.setToAddresses(toAddresses);
        mail.setPlainTextBody('hi hi');
        mail.setSubject('hello');
        Messaging.sendEmail(new Messaging.SingleEmailMessage[]{mail});
    */
     
}