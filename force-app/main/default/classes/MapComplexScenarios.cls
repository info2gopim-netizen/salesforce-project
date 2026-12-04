public class MapComplexScenarios {
    
    public static void mergeTwoMapsWithKey(){
        Map<String,Object> firstMap = new Map<String,Object>{'001'=> new Map<String,Object>{'field1'=>'abc','field2'=>'bcd'}};
            Map<String,Object> secondMap = new Map<String,Object>{'001'=> new Map<String,Object>{'field3'=>'efg','field4'=>'hij'}};
                Map<String,Object> mergedMap = new Map<String,Object>();
        for(String eachId: firstMap.keySet()){
            Map<String, Object> firstMapValue = (Map<String, Object>)firstMap.get(eachId);
            Map<String, Object> secondMapValue = (Map<String, Object>)secondMap.get(eachId);
            Map<String, Object> tempMap = new Map<String, Object>();
            tempMap.putAll(firstMapValue);
            tempMap.putAll(secondMapValue);
            mergedMap.put(eachId, tempMap );
        }
        System.Debug(mergedMap);
    }
    
    public static void mergeTwoMapsWithKeyDynamic(){
        Set<Id> setAcctIds = new Set<Id>();
        List<Contact> contactList=[select id,accountid,FirstName,LastName,Email from Contact where accountid !=null LIMIT 3];
        Map<String,Object> contactMap = new Map<String,Object>();
        for(Contact con:contactList){
            setAcctIds.add(con.AccountId);
            Map<String,Object> eachContMap = new Map<String,Object>();
            eachContMap.put('FirstName', con.FirstName);
            eachContMap.put('LastName', con.LastName);
            eachContMap.put('Email', con.Email);
            contactMap.put(con.AccountId, eachContMap);  
        }
        
        //  System.debug('contactMap**'+ JSON.serialize(contactMap));
        
        List<Account> listAccounts = [SELECT Id,Name,Industry FROM Account WHERE Id IN:setAcctIds AND Industry != NULL];
        Map<String,Object> accountMap = new Map<String,Object>();
        for(Account acctObj:listAccounts){
            Map<String,Object> eachAccntMap = new Map<String,Object>();
            eachAccntMap.put('AccountName', acctObj.Name);
            eachAccntMap.put('Industry', acctObj.Industry);
            accountMap.put(acctObj.Id, eachAccntMap);  
        }
        //  System.debug('accountMap**'+ JSON.serialize(accountMap));
        Map<String,Object> mergedMap = new Map<String,Object>();
        Map<String, Object> secondMapValue;
        for(String eachId: contactMap.keySet()){
            Map<String, Object> firstMapValue = (Map<String, Object>)contactMap.get(eachId);
            if(accountMap.get(eachId) != null){
                secondMapValue = (Map<String, Object>)accountMap.get(eachId);
            } else {
                secondMapValue = new Map<String, Object>();
                secondMapValue.put('AccountName', 'No Account');
                secondMapValue.put('Industry', 'No Industry');
            }
            
            Map<String, Object> tempMap = new Map<String, Object>();
            tempMap.putAll(firstMapValue);
            tempMap.putAll(secondMapValue);
            mergedMap.put(eachId, tempMap );
        }
        Map<String, Object> finalResultMap = new Map<String, Object>();
        finalResultMap.put('FinalMap', mergedMap.values());
        System.debug('JSON String** '+  JSON.serialize(finalResultMap));        
    }    
    public static void mapContacts(){
        List<Contact> contactList=[select id,accountid from Contact where accountid!=null];
        map<Id,List<Contact>> contactMap=new map<Id,List<Contact>>();
        for(Contact con:contactList){
            if(contactMap.containsKey(con.accountid)){
                contactMap.get(con.AccountId).add(con);
            }else{
                contactMap.put(con.AccountId,new List<Contact>{con});
            }
        }
    }
    
    public static void mapContactsScenarioTwo(){
        List<Contact> contactList=[select id,accountid from Contact where accountid!=null];
        map<Id,List<Contact>> contactMap=new map<Id,List<Contact>>();
        for(Contact con:contactList){
            if(!contactMap.containsKey(con.accountid)){
                List<Contact> conList=new List<Contact>();
                conList.add(con);
                contactMap.put(con.accountid,conList);
            }else{
                List<Contact> conList=contactMap.get(con.accountid);
                conList.add(con);
                contactMap.put(con.accountid,conList);  
            }
        }
    }
    
    public static void mapContactsScenarioThree(){
        
        Map<Id, List<Contact>> maponobject = new Map<Id, List<Contact>>();
        List<Contact> newcontact = new List<Contact>();
        newcontact = [select Id,AccountId from Contact limit 10];
        //System.debug('-------'+newcontact);
        for(Contact con: newcontact){
            if(con.AccountId != null){
                if(!maponobject.containsKey(con.AccountId)) {
                    maponobject.put(Con.AccountId, new List<Contact>());
                } } }
        
        System.debug('1st Case'+maponobject);
    }
    public static void mapContactsScenarioFour(){
        
        Map<Id, List<Contact>> maponobject = new Map<Id, List<Contact>>();
        
        List<Contact> newcontact = new List<Contact>();
        newcontact = [select Id,AccountId from Contact limit 10];
        //System.debug('-------'+newcontact);
        for(Contact con: newcontact){
            if(con.AccountId != null){
                if(!maponobject.containsKey(con.AccountId)) {
                    maponobject.put(Con.AccountId, new List<Contact>{con});
                } } }
        
        System.debug('2st Case'+maponobject);
    }
    
    
}