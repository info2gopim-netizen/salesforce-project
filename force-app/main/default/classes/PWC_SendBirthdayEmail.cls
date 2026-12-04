public without sharing class PWC_SendBirthdayEmail {

    public class InvocableVariables {
        //Invocable varibale used in flow to send the value of contract Id
        @InvocableVariable public String emailIDs;
        @InvocableVariable public String empNames;
        
        
    }
    
    /**************************************************************************************************
* @Author       : Priyanka
* @Date         : 10/10/2022 
* @description  : This method is invoked from apex action in flow builder and sends email to provider with attachments LOB specific.
* @param        : flow variable
* @return       : void 
* @Revision(s)  : [Date] - [Change Reference] - [Changed By] - [Description]   
***************************************************************************************************/

    @InvocableMethod(label = 'Send email')
    public static void sendEmailtoprovider(List < InvocableVariables > variables){
        //get the contract id passed from the flow
        
            String emailIDs = variables.get(0).emailIDs;
            String empNames = variables.get(0).empNames;
            String emailTemplateName = 'Neelima_POC_1672991955724';
            
            //query the email template
            EmailTemplate emailTemplate = [SELECT Id, body, HtmlValue,DeveloperName, Subject FROM EmailTemplate WHERE DeveloperName=: emailTemplateName WITH SECURITY_ENFORCED];
            //adding merge fields
            String body = emailTemplate.HtmlValue;
            body = body.replace('{EmployeeNames}', empNames);
            
            //set the to address
            List<String> addressList = new List<String>();
            if(emailIDs != null){
                addressList.add(emailIDs); }
            //adding all the details to send the email
            Messaging.SingleEmailMessage messages = new Messaging.SingleEmailMessage();
            
            messages.setHtmlBody(body);
            messages.setTemplateId(emailTemplate.Id);
            messages.setSubject(emailTemplate.Subject);
            messages.setSaveAsActivity(false);
            messages.setToAddresses(addressList);
            
            List<Messaging.SingleEmailMessage> sendmessages = new List<Messaging.SingleEmailMessage>();
            
            sendmessages.add(messages);
            
            Messaging.sendEmail(sendmessages, true);
            
        }
    
}