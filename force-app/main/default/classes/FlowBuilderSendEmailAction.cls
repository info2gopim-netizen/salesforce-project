public class FlowBuilderSendEmailAction {
    
    public class InvocableVariables {
        //Invocable varibale used in flow to send the value of contract Id
        @InvocableVariable(label='Contact RecordId' description='Id of the Case Record'  required = true)
        public Id CaseId;
        @InvocableVariable(label='Record Id' description='Id of the Contact Record'  required = true)
        public String ContactId;
        @InvocableVariable(label='Case Number' description='Id of the Contact Record'  required = true)
        public String sCaseNumber;
        
    }
    
    @InvocableMethod(label='Send Email to Contact' description='Send Email to Contact' category='Case')
    public static void sendEmailToContact(List<InvocableVariables> invicaVars) {
        
        System.debug('invicaVars!' + invicaVars);//InvocableVariables:[CaseId=0030o00003q7FzkAAE, ContactId=5000o00002hucd4AAA, sCaseNumber=00001038]
        //String contactId = invicaVars[0].ContactId;
        String contactId = invicaVars.get(0).ContactId;
        System.debug('contactId!' + contactId);
        String caseNumber = invicaVars.get(0).sCaseNumber;
        System.debug('caseNumber!' + caseNumber);
        Messaging.SingleEmailMessage message = new Messaging.SingleEmailMessage();
        message.toAddresses = new String[] { 'gopimarri89@gmail.com' };
    //    message.setTargetObjectId(contactId);
        //  message.setWhatId(ContactId);
        message.subject = 'Your case has been received ';
        message.plaintextbody = 'Hi, Your case has been received '+ caseNumber;
        message.setSaveAsActivity(true);
        Messaging.SingleEmailMessage[] messages = new List<Messaging.SingleEmailMessage> {message};
            Messaging.SendEmailResult[] results = Messaging.sendEmail(messages);
        if( results[0].success){
            System.debug('Email has been sent succesfully!!');
        } else {
            System.debug('Email has sent failed' + results[0].errors[0].message);
        }
        
    }
    
}