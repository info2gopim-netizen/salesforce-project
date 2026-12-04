/************************************************************************************
* Class Name        :   EEA_CreateTestDataFromCSV
* Usage             :   Mass create test data without running through eachobject
* Author            :   
* Last Modified By  :  
* Version           :   1.0
* Methods           :   RunDataCreationFromCSV()
*                   :   CreateTestAccountRecords()
*                   :   createTestContactRecords()
*************************************************************************************/

public class ReadFileFromStaticResourceWriteToContact {
    
    public static void createTestContactRecords(){    
        //Contact
        StaticResource contactResource = [Select Body From StaticResource where Name LIKE 'ContactCsv'];
        blob conCsv = contactResource.Body;
        String cContentFile = conCsv.toString();
        List<String> cFilelines = cContentFile.split('\n');
        List<Contact> lContact = new List<Contact>();
        for (Integer i=1;i<cFilelines.size();i++){
            Contact tempContact = new Contact();
            List<String> cInputvalues = cFilelines[i].split(',');
            
            //  tempContact.recordTypeId = Schema.SObjectType.Contact.getRecordTypeInfosByName().get('Related Admin Contacts').getRecordTypeId();
            tempContact.LastName = cInputvalues[0];
            tempContact.FirstName = cInputvalues[1];
            //   tempContact.Account = new Account( AccountExtID__c = cInputvalues[2]);
            tempContact.TITLE = cInputvalues[2];
            tempContact.FAX = cInputvalues[3];
            tempContact.PHONE = cInputvalues[4];
            //   tempContact.PHONE_EXTENSION__C = cInputvalues[6];
            tempContact.EMAIL = cInputvalues[5];
            //  tempContact.Type_of_Contact__c = cInputvalues[8];
            lContact.add(tempContact);
        }
        
        if(!lContact.isEmpty()){
            insert lContact;
            System.debug('List of COntacts*** '+lContact);
        }
    }
}