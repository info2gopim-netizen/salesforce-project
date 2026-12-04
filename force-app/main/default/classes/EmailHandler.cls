public class EmailHandler
{
    private static String emailTemplate = 'ConsumptionDetails';
    private static String emailId = 'gopimarri89@gmail.com';
    
    public static void sendEmail()
    {
        String msg = 'Hello How are you!!';
        Messaging.SingleEmailMessage emailTobeSent = new Messaging.SingleEmailMessage();
        List <String> listEmailMembers = new List<String>();
        listEmailMembers.add(emailId);
        emailTobeSent.setToAddresses(listEmailMembers);
        emailTobeSent.setSubject('Hi, Just Testing');
        emailTobeSent.setHtmlBody('msg : ' + msg);
        Messaging.SendEmailResult [] r1 = Messaging.sendEmail(new Messaging.SingleEmailMessage[] {emailTobeSent});
        System.debug('Mail Response**'+r1);
    }
    
    public static void sendEmailByTemplateId()
    {
        EmailTemplate et = [SELECT id,name  FROM EmailTemplate where Developername = :emailTemplate ];
        System.debug('Result**'+et);
        Messaging.SingleEmailMessage emailTobeSent = new Messaging.SingleEmailMessage();
        List <String> listEmailMembers = new List<String>();
        listEmailMembers.add(emailId);
        emailTobeSent.setToAddresses(listEmailMembers);
        emailTobeSent.setTemplateId(et.id);
        emailTobeSent.setTargetObjectId(UserInfo.getUserId());
        emailTobeSent.setSaveAsActivity(false);
        Messaging.SendEmailResult [] r1 = Messaging.sendEmail(new Messaging.SingleEmailMessage[] {emailTobeSent});
        System.debug('Mail Response**'+r1);
    }
    
    
    
    public static void sendEmailWithAttachment()
    {
        EmailTemplate et = [SELECT id,name  FROM EmailTemplate where Developername = :emailTemplate ];
        System.debug('Result**'+et);
        Messaging.SingleEmailMessage emailTobeSent = new Messaging.SingleEmailMessage();
        List <String> listEmailMembers = new List<String>();
        listEmailMembers.add(emailId);
        emailTobeSent.setToAddresses(listEmailMembers);
        emailTobeSent.setTemplateId(et.id);
        emailTobeSent.setTargetObjectId(UserInfo.getUserId());
        emailTobeSent.setSaveAsActivity(false);
        
        Messaging.EmailFileAttachment attach = new Messaging.EmailFileAttachment();
        attach.setContentType('application/pdf');
        attach.setFileName('Myfile.pdf');
        attach.setInline(false);
        attach.Body = Blob.valueOf('Some Text');
        emailTobeSent.setFileAttachments(new Messaging.EmailFileAttachment[] { attach });
        
        Messaging.SendEmailResult [] r1 = Messaging.sendEmail(new Messaging.SingleEmailMessage[] {emailTobeSent});
        System.debug('Mail Response**'+r1);
    }
    
    
    public static void sendEmailAndManageHistory()
    {
        ID ContactId = '0030o00002p7J5p';
        ID whatId = '5000o00002JNkUv';
        EmailTemplate et = [SELECT id,name  FROM EmailTemplate where Developername = :emailTemplate ];
        Messaging.SingleEmailMessage emailTobeSent = new Messaging.SingleEmailMessage();
        List <String> listEmailMembers = new List<String>();
        listEmailMembers.add(emailId);
        emailTobeSent.setToAddresses(listEmailMembers);
        emailTobeSent.setTemplateId(et.id);
        emailTobeSent.setTargetObjectId(ContactId);
        emailTobeSent.saveAsActivity = true;
        emailTobeSent.setWhatId(whatId);
        Messaging.SendEmailResult [] r1 = Messaging.sendEmail(new messaging.SingleEmailMessage[] {emailTobeSent});
        System.debug('Mail Response**'+r1);
    }
    
    
    public static void sendEmailWithAttachmentFromVF()
    {
        ID caseId = '5000o00002JNkUv';
        ID contactId = '0030o00002p7J5p';
        
        EmailTemplate et = [SELECT id,name  FROM EmailTemplate where Developername = :emailTemplate ];
        System.debug('Result**'+et);
        Messaging.SingleEmailMessage emailTobeSent = new Messaging.SingleEmailMessage();
        List <String> listEmailMembers = new List<String>();
        listEmailMembers.add(emailId);
        emailTobeSent.setToAddresses(listEmailMembers);
        emailTobeSent.setTemplateId(et.id);
        emailTobeSent.setTargetObjectId(contactId);
        
        emailTobeSent.setWhatId(caseId);
        // emailTobeSent.setSaveAsActivity(false);
        
        PageReference pdf = Page.Demo_PrintPDF;
        pdf.getParameters().put('caseId', caseId);
        pdf.setRedirect(true);
        
        Blob b = pdf.getContent();
        
        Messaging.EmailFileAttachment efa = new Messaging.EmailFileAttachment();
        efa.setFileName('Test' + '.pdf');
        efa.setBody(b);
        
        
        emailTobeSent.setFileAttachments(new Messaging.EmailFileAttachment[] { efa });
        
        Messaging.SendEmailResult [] r1 = Messaging.sendEmail(new Messaging.SingleEmailMessage[] {emailTobeSent});
        System.debug('Mail Response**'+r1);
    }
    
    // Public method
    public static void sendMail(String address, String subject, String body) {
        // Create an email message object
        Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
        String[] toAddresses = new String[] {address};
            mail.setToAddresses(toAddresses);
        mail.setSubject(subject);
        mail.setPlainTextBody(body);
        // Pass this email message to the built-in sendEmail method
        // of the Messaging class
        Messaging.SendEmailResult[] results = Messaging.sendEmail(
            new Messaging.SingleEmailMessage[] { mail });
        // Call a helper method to inspect the returned results.
        inspectResults(results);
    }
    // Helper method
    private static Boolean inspectResults(Messaging.SendEmailResult[] results) {
        Boolean sendResult = true;
        // sendEmail returns an array of result objects.
        // Iterate through the list to inspect results.
        // In this class, the methods send only one email,
        // so we should have only one result.
        for (Messaging.SendEmailResult res : results) {
            if (res.isSuccess()) {
                System.debug('Email sent successfully');
            } else {
                sendResult = false;
                System.debug('The following errors occurred: ' + res.getErrors());                 
            }
        }
        return sendResult;
    }
    
    public static string getTableBody(List<Lead> myList){
        
        String body = '';
        //open table..
        body = '<table border="1" style="border-collapse: collapse"><caption>Request Summary Data</caption><tr><th>Name</th><th>Phone</th></tr>';
        List<Lead> listLeads = [SELECT ID,Name,Phone FROM Lead LIMIT 2];
        //iterate over list and output columns/data into table rows...
        for(Lead l : myList){
            String myName = l.Name; if(l.Name == null){myName = '[Not Provided]';}
            String myPhone = l.Phone; if(l.Phone == null){myPhone = '[Not Provided]';}           
            body += '<tr><td>' + myName + '</td><td>' + myPhone + '</td></tr>';        
        }
        //close table...
        body += '</table>';
        
        return body;
        
    }
}