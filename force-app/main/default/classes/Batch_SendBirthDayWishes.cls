global class Batch_SendBirthDayWishes implements Database.Batchable<sObject>,Database.Stateful 
{
    
    //global final String query = 'SELECT Id, Name, DOB__c, Email__c FROM BirthDayTracker__c WHERE DOB__c = TODAY ';
    global List<String> eventMessages = new List<String>();
    
    global Database.QueryLocator start(Database.BatchableContext BC)
    {
        Date tody = system.today();
        String soqlQuery = 'SELECT Id, Name, Email__c,DOB__c FROM BirthDayTracker__c WHERE DAY_IN_MONTH(DOB__c) = ' + tody.day() +  ' AND CALENDAR_MONTH(DOB__c) = ' + tody.month();
        return Database.getQueryLocator(soqlQuery);
    }
    
    global void execute(Database.BatchableContext BC, List<sObject> scope)
    {
        
        List<BirthDayTracker__c> teacherList = (List<BirthDayTracker__c>) scope;
        
        List<Messaging.SingleEmailMessage> techMailList = new List<Messaging.SingleEmailMessage>();
        Id templateId = [select id from EmailTemplate where Name = 'BirthDayEmailTemplate' LIMIT 1].id;
        
        for (BirthDayTracker__c teach : teacherList) {
            System.debug('=================teach:'+teach);
            system.debug(teach);
            
            system.debug('Send to: ' + teach.Name);
            Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage(); 
            String[] toAddresses = new String[] {teach.Email__c};
            mail.setToAddresses(toAddresses);
            mail.setSubject('Happy BirthDay ' + teach.Name);
            mail.setPlainTextBody('Happy Birthday :) ' + teach.Name);
            mail.setTemplateId(templateId); //Id of the Email Template
            mail.setHtmlBody(templateId);
            techMailList.add(mail);
            
        }
        if(!techMailList.isEmpty()) {
            try{
                Messaging.sendEmail(techMailList);
            }
            catch (Exception ex) {
                eventMessages.add('Unable to send email to Teacher: '+ ex.getStackTraceString());
            }
        }
    }
    
    global void finish(Database.BatchableContext BC)
    {
        AsyncApexJob a = [SELECT Id, Status, NumberOfErrors, JobItemsProcessed, TotalJobItems, CreatedBy.Email FROM AsyncApexJob WHERE Id = :BC.getJobId()];
        
        // Send an email to the Apex job's submitter notifying of job completion. 
        Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
        String[] toAddresses = new String[] {a.CreatedBy.Email};
            mail.setToAddresses(toAddresses);
        mail.setSubject('SendBirthdayBatch: ' + a.Status);
        mail.setPlainTextBody
            ('The batch Apex job processed ' + a.TotalJobItems +' batches with '+ a.NumberOfErrors + ' failures.');
        Messaging.sendEmail(new Messaging.SingleEmailMessage[] { mail });
    }
    
}