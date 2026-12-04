/**ReadFileFromStaticResource staticObj = new ReadFileFromStaticResource();
staticObj.loadDataToCustomMetadata();*/
//Insert and Update multiple custom metadata records through Salesforce Apex
public class ReadFileFromStaticResourceMetadata {
    public  void loadDataToCustomMetadata(){    
        
        Metadata.DeployContainer mdContainer = new Metadata.DeployContainer();
        String nameSpacePrefix =''; // if the metadata belongs to any package than include the namespace.                
        //Contact
        StaticResource contactResource = [Select Body From StaticResource where Name LIKE 'AssignmentTeams'];
        SYstem.debug('contactResource'+ contactResource);
        blob conCsv = contactResource.Body;
        String cContentFile = conCsv.toString();
        List<String> cFilelines = cContentFile.split('\n');
        SYstem.debug('cFilelines'+ cFilelines);
        try{
            for (Integer i=1;i<cFilelines.size();i++){
                
                List<String> cInputvalues = cFilelines[i].split(',');
                //First Record 
                Metadata.CustomMetadata firstMetadataRec =  new Metadata.CustomMetadata();
                firstMetadataRec.fullName = nameSpacePrefix + 'Opportunity_And_Account_Teams__mdt.First'+ i;
                firstMetadataRec.label = cInputvalues[1];          
                //adding values to fields
                Metadata.CustomMetadataValue customField1 = new Metadata.CustomMetadataValue();
                customField1.field = 'UserEmail__c';
                customField1.value = cInputvalues[4];
                firstMetadataRec.values.add(customField1);            
                Metadata.CustomMetadataValue customField2 = new Metadata.CustomMetadataValue();
                customField2.field = 'UserName__c';
                customField2.value = cInputvalues[5];
                firstMetadataRec.values.add(customField2);                       
                Metadata.CustomMetadataValue customField3 = new Metadata.CustomMetadataValue();
                customField3.field = 'User_Range__c';
                customField3.value = cInputvalues[6];
                firstMetadataRec.values.add(customField3);        
                Metadata.CustomMetadataValue customField4 = new Metadata.CustomMetadataValue();
                customField4.field = 'User_Role__c';
                customField4.value = cInputvalues[7];
                firstMetadataRec.values.add(customField4);
                mdContainer.addMetadata(firstMetadataRec);  //adding record container that will be used to deploy the records in custom metadata. 
                system.debug('mdContainer**'+mdContainer);   
            }
            
            Id jobId = Metadata.Operations.enqueueDeployment(mdContainer, null);
            system.debug('jobId***'+jobId);
        }
        catch(Exception ex){
            SYstem.debug('Exception'+ ex.getLineNumber() +'Message'+ex.getMessage());
        }
    }
     /**
     *@desc: A method to bulk update the custom metadata records . 
     **/
    public void updateBulkMetadata(){
        try{
            Metadata.DeployContainer mdContainer = new Metadata.DeployContainer();
            for(Opportunity_And_Account_Teams__mdt objMetadata :[SELECT Id, DeveloperName,
                                                     MasterLabel, Label, UserEmail__c,
                                                     UserName__c, User_Range__c,User_Role__c
                                           FROM Opportunity_And_Account_Teams__mdt]){
                Metadata.CustomMetadata metadataRec =  new Metadata.CustomMetadata();
                metadataRec.fullName = 'Opportunity_And_Account_Teams__mdt.'+objMetadata.DeveloperName;
                metadataRec.label = objMetadata.MasterLabel;
                Metadata.CustomMetadataValue customFieldtoUpdate = new Metadata.CustomMetadataValue();
                customFieldtoUpdate.field = 'User_Role__c';
                customFieldtoUpdate.value = false;
                metadataRec.values.add(customFieldtoUpdate);
                mdContainer.addMetadata(metadataRec);
            }
            system.debug('mdContainer**'+mdContainer);            
            // Enqueue custom metadata deployment
            // jobId is the deployment ID
            Id jobId = Metadata.Operations.enqueueDeployment(mdContainer, null);
            system.debug('jobId***'+jobId);                                   
        }catch(exception ex){
            system.debug('exception '+ex.getMessage());                                 
        }       
    }
    
      public String gettextFromSomeUniqueName() 
    {
            StaticResource sr = [ select Body from StaticResource where Name = 'ShipLocationTransfer'];
            return sr.Body.toString();
    }
}