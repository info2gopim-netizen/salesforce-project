public class SendMassEmails {
    
    List<Id> contactList = new List<Id>();
    List<ID> whatIds = new List<ID>();
    
    public void createContactAndSendMassEmail(){
        
        Contact contObj = new Contact();
        contObj.firstName = 'Gopi';
        contObj.lastName = 'Marri';
        contObj.email = 'gopimarri89@gmail.com';
        contObj.Phone = '919014678568';
        contObj.description = 'This is Test contact created for outboundemailservice.';
        insert contObj;
        
        contactList.add(contObj.id);
        
        system.debug('==>created Contact is==>'+contObj.id);
        
        if(contactList !=null && contactList.size()>0){
            
            Messaging.MassEmailMessage mail = new Messaging.MassEmailMessage();
            mail.setTargetObjectIds(contactList);
            //Get the email template id to send the html email message.
            mail.setTemplateId([SELECT id FROM EmailTemplate WHERE Name = 'Sales: New Customer Email'].id);
            
            mail.saveAsActivity = false;
            Messaging.sendEmail(new Messaging.MassEmailMessage[] { mail });

        }
        
    }
    
    
    /*private final List<Id> contactids;
public List<Contact> con;

public SendMassEmails(ApexPages.StandardController controller)
{
con = [select Id from Contact limit 250 ];
for(Integer i=0;i<250;i++)
{
contactids.add(con[i].Id);
}  
}

public void SendEmail()
{
Messaging.MassEmailMessage mail = new Messaging.MassEmailMessage();
mail.setTargetObjectIds(contactids);
mail.setTemplateId('00X7F000001AAtaUAG');
Messaging.sendEmail(new Messaging.MassEmailMessage[] { mail });
}  

*/
    
    
    
}