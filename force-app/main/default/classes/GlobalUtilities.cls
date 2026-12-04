global class GlobalUtilities 
{
    public static Set<Id> getUniqueIds(List<sObject> sObs)
    {
        System.debug('I am from GlobalUtilities.getUniqueIds'+ sObs);
        Set<Id> setIds = new Set<Id>();
        for(sObject sObj: sObs)
        {
            setIds.add(sObj.Id);
            
        }
        
        return setIds;
    }
    /**Convert Your 15 digit ID to 18 DigitId*/
    
    public static void convertStringToId(String recordId){
        String fifteenDigit = '500i0000006oHua'; // Your 15 digit salesforce Id
        Id eighteenDigit = fifteenDigit;        
        System.debug('15 Digit Id is => ' + fifteenDigit);
        System.debug('18 Digit Id is => ' + eighteenDigit);
    }
    
    /**Simplest Way To Get Current User Profile In Apex Class**/
    
    public static void getCurrentUserProfileDetails(){
        
        Id curProfileId = UserInfo.getProfileId();
        String profName = [SELECT ID,Name FROM Profile WHERE ID=:curProfileId].Name;
        System.debug('Profile Name>>>>>'+ profName);
        
    }
    
    //below method is used to send email with the error details
    public static void sendEmailFromFinish(String jobId,Map<Id,String> errMessageMap){
        
        AsyncApexJob jobDetails = [SELECT Id,Status,ExtendedStatus,NumberOfErrors,JobItemsProcessed,TotalJobItems,CreatedBy.Email FROM AsyncApexJob WHERE ID =:jobId];
        
        //Send Email to the user
        Messaging.SingleEmailMessage email = new Messaging.SingleEmailMessage();
        email.setTargetObjectId(UserInfo.getUserId());
        email.setSaveAsActivity(false);
        email.setSubject('Job Status'+jobDetails.Status+' Job Id: '+jobDetails.Id);
        String errMessage = '';
        for(Id errId: errMessageMap.keySet()){
            errMessage = errMessage + errId + ':'+ errMessageMap.get(errId)+'\n';
        }
        email.setPlainTextBody('Apex Job failed for below records:'+'\n'+errMessage);
        
        Messaging.sendEmail(new Messaging.SingleEmailMessage[]{email});
        
    }
    
    /**
* Any other alternate way to implement  to call future method from Batch Apex?
Yes,Only from finish method can be called.

If we try to call from execute method ,We will not get any compilation error but in run time we will
get below error
"First error: Future method cannot be called from a future or batch method: DT_Utility.sendEmail()" */
    
    @future
    public static void sendEmail(){
        Messaging.SingleEmailMessage email = new Messaging.SingleEmailMessage();
        String[] toAddress  = new String[]{'gopimarri89@gmail.com'};
            email.setToAddresses(toAddress);
        email.setSubject('Welcome to salesforce email service');
        email.setPlainTextBody('welcome to plain text body');
        
        Messaging.sendEmail(new Messaging.SingleEmailMessage[]{email});
    }
    
    /* getListObjectsFromMap: Provides logic to handle JSON without List node to return it as one  By reflection*/
    public static List<Object> getListObjectsFromMap(Map<String,Object> objectsMap, String jsonNode) {
        Object obj = objectsMap.get(jsonNode);
        
        if (obj instanceof List<Object>) {
            return (List<Object>)obj;
        } else {
            List<Object> objList = new List<Object>();
            Object mapSO = (Object) objectsMap.get(jsonNode);
            
            if (mapSO != null) {
                objList.add(mapSO);
                return objList;
            }
            
            return null;
        }
    }
    
    /**  remove all special characters from String in Apex*/
    public static void removeSpecialCharacterFroString(){
        
        String strText = 'Welcome - to! % $sale&sforce \\ /code # crack %';
        strText = strText.replaceAll('[^a-zA-Z0-9\\s+]', '');
        System.debug('strText ======> '+strText);
    }
    
    /** Below method is used to get the childrelationship name **/
    public static void getChildRelationShipName(){
        
        for (ChildRelationship relation : SObjectType.Parent_Object__c.getChildRelationships())
        {
            if (relation.getChildSObject() == Child_Object__c.sObjectType)
            {
                system.debug(relation.getRelationshipName());
            }
        }
        
    }
    
    /** Contactenation with strint**/
    
    /** This method is used to increment linenumber Example line number: String readLineNumber = '0001.0015.0001';**/
    private string incrementFirstLineNumber(String lineNumber){
        String finalVal = '';
        if(!String.isEmpty(lineNumber)){
            String readLineNumber = lineNumber;
            String[] splitByDot = readLineNumber.split('\\.');
            For(Integer i=0;i<splitByDot.size();i++){
                if(i == 0){
                    String incrByOne = '000'+String.valueOf(Integer.valueOf(splitByDot[0])+1);
                    finalVal = incrByOne.replace(splitByDot[i], incrByOne);
                }
                else if( i != 0){
                    finalVal = finalVal +'.'+splitByDot[i];
                }
            }
        }
        
        return finalVal;
    }
    
    /*
* Generate Random UUID
*
*/
    global static String NewGuid() {
        String returnValue;
        Blob b = Crypto.GenerateAESKey(128);
        String h = EncodingUtil.ConvertTohex(b);
        returnValue = h.SubString(0,4);
        returnValue += '-';
        returnValue += h.SubString(4,8);
        returnValue += '-';
        returnValue += h.SubString(8,12);
        returnValue += '-';
        returnValue += h.SubString(12,16);
        returnValue += '-';
        returnValue += h.SubString(16,19);
        return returnValue;
    }
    
    
}