/*By Default SOQL not Support for selecting All Fileds
SELECT * From sObject
check below generic class this class accepts the object name, based on object name it gives the  SOQL query in the form String.*/

public inherited sharing class SchemaClassDemo {
    
    public static string getSOQLQuery(String strObjectName) {
        if(!String.isBlank(strObjectName)) {
            String strQuery = 'SELECT ';
            list<Schema.DescribeSObjectResult> objDiscribe = Schema.describeSObjects(new List<String>{strObjectName});
            map<String, Schema.SObjectField> objFileds = objDiscribe[0].fields.getMap();
            list<String> lstOfFieldNames = new list<String>(objFileds.keySet());
            strQuery = strQuery + String.join(lstOfFieldNames, ', ') + ' FROM ' +strObjectName;
            System.debug('Query>>>'+ strQuery);
            return strQuery;
        }
        else {
            return null;
        }
    }
    
    /**  How to get Default Record Type Id of object using apex in salesforce */
    
    public static string getDefaultRecordTypeIdOfObject(){
        String recordTypeId;
        Schema.DescribeSObjectResult describeResult = Account.getsObjectType().getDescribe();
        List<Schema.RecordTypeInfo> rtInfos = describeResult.getRecordTypeInfos();
        for(Schema.RecordTypeInfo rtInfo : rtInfos) {
            
            if(rtInfo.isDefaultRecordTypeMapping()) {       
                System.debug('Default Record Type Id ====> '+rtInfo.getRecordTypeId());
                recordTypeId = rtInfo.getRecordTypeId();
            }
        }  
        return recordTypeId;
    }
    
    /** Getting RecordType DeveloperName Let assume Record Type Name  is "Cluster Account" on Account Object
you want Developer Name of the Record type use below sample code***/
    public static void getRecordTypeDeveloperName(){
        
        String strRecordDevName = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Cluster Account').getDeveloperName();
        System.debug('Record Developer Name ====> '+strRecordDevName);
        /*the above code returns the developer name based on the record type name
Assume you have record type id instead of name use below sample code*/
        String strRecordDevName1 = Schema.SObjectType.Account.getRecordTypeInfosById().get('012w0000000kgdfAAQ').getDeveloperName();
        System.debug('Record Developer Name ====> '+strRecordDevName1);
        
    }
}

/*
* String strQuery = SchemaClassDemo.getSOQLQuery('Account');
strQuery += ' WHERE Industry = \'Banking\' LIMIT 1';
System.debug('Account Records ====>  '+Database.query(strQuery));*/