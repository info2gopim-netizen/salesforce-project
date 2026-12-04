public class MapUtils {
    
    public static void displayMapValues()
    {
        Map<string,string> countryISTCodeMap = new Map<string,string>{'India'=>'91','USA'=>'001', 'India'=>'911'};
            countryISTCodeMap.put('Amaravathi','91');
        countryISTCodeMap.put('Guntur','001');
        
        system.debug('countryISTCodeMap result: '+countryISTCodeMap+' with size '+countryISTCodeMap.size());
        system.debug('countryISTCodeMap keys: '+countryISTCodeMap.keyset());
        system.debug('countryISTCodeMap values: '+countryISTCodeMap.values());
        system.debug('countryISTCodeMap search: '+countryISTCodeMap.containsKey('India'));
        system.debug('countryISTCodeMap fetching value based on key: '+countryISTCodeMap.get('India'));
        
    }
    
    Map<Integer,String> colors = new  Map<Integer,String>();
    
    public static void printMapAllMethods()
    {
        //Map holds key and value pair.
        //Syntax: Map<datatype,datatype> mapName = new Map<datatype,datatype>();
        /*Map<string,string> countryISTCodeMap = new Map<string,string>();
countryISTCodeMap.put('India','91');
countryISTCodeMap.put('USA','001');
countryISTCodeMap.put('India','911');//replaces old value with new value.*/
        Map<string,string> countryISTCodeMap = new Map<string,string>{'India'=>'91','USA'=>'001', 'India'=>'911'};
            
            system.debug('countryISTCodeMap result: '+countryISTCodeMap+' with size '+countryISTCodeMap.size());
        system.debug('countryISTCodeMap keys: '+countryISTCodeMap.keyset());
        system.debug('countryISTCodeMap values: '+countryISTCodeMap.values());
        system.debug('countryISTCodeMap search: '+countryISTCodeMap.containsKey('India'));
        system.debug('countryISTCodeMap fetching value based on key: '+countryISTCodeMap.get('India'));
        //map keys are case-sensitive.
        
    }
    
    public Static void printAccountdetails()
    {
        Map<Id,Account> accMap = new Map<Id,Account>([Select Id,Name,Industry from Account limit 10]);
        for(Id id: accMap.keySet())
        {
            System.debug('Account Name:'+ accMap.get(id).name);
        }
    }    
    public void printMapValues()
    {
        colors.put(0, 'Red');
        colors.put(1, 'Yellow');
        colors.put(2, 'Green');
        
        Set<Integer> keys = colors.keySet();
        List<String> cols = colors.values();
        for(Integer keyVal: keys)
        {
            system.debug('Key Value is: '+ keyval+' Color name is : '+ cols.get(keyval));
        }
    }
    
    public static void printDictionaryWords()
    {
        Map<String,Integer> dictWords = new Map<String,Integer>();
        dictWords.put('Welcome', 1);
        dictWords.put('Hello', 50);
        dictWords.put('Bye', 1000);
        
        for(String words: dictWords.keySet())
        {
            System.debug('Hi '+words+'==>'+dictWords.get(words));
            
        }
        
    }
    
    public static void nestedMapExample()
    {
        Map<String,Integer> wordDictionary  = new Map<String,Integer>();
        wordDictionary.put('Welcome', 1);
        wordDictionary.put('Hello', 50);
        wordDictionary.put('Bye', 1000);
        
        Map<Integer,List<String>> pageToWordMap  = new  Map<Integer,List<String>>();
        List<String> wordList = new List<String>();
        for(String currword: wordDictionary.keySet())
        {
            Integer currePage = wordDictionary.get(currword);
            if(!pageToWordMap.containsKey(currePage))
            {
                pageToWordMap.put(currePage, new List<String>());
            }
            pageToWordMap.get(currePage).add(currword);
            
        }
        System.debug('Nested Map:'+pageToWordMap);
        System.debug('Word Dictionary:'+wordDictionary);
    }
    
    Map<ID,Account> accDetails = new Map<ID,Account>([select Id,Name from Account LIMIT 10]);
    
    public void printNames()
    {
        System.debug('MapExample3' + accDetails);
        for(ID ids: accDetails.keySet())
        {
            System.debug('Account Details : ' + accDetails.get(ids));
        }
    }
    
    public static void contactsNestedList()
    {
        Map<Id,List<Contact>> mapCotactIdList = new Map<Id,List<Contact>>();
        System.debug(System.now() + '' + System.now().millisecond());
        
        for(Contact con: [select AccountId,Name from Contact limit 10 offset 1])
        {
            List<Contact> lstContact = mapCotactIdList.get(con.AccountId);
            if(lstContact ==  null)
            {
                lstContact = new List<Contact>();
                mapCotactIdList.put(con.AccountId, lstContact);
            }
            lstContact.add(con);
        }
        
        system.debug(system.now() + ' ' + system.now().millisecond());
        System.debug('Nested Map:'+mapCotactIdList);
        
    }
    
    public static void addAccountsToMap()
    {
        Map<ID,Account> mapAcc = new Map<ID,Account>();
        
        Account ac1 = new Account(Name='TestMap1',Industry='Education');
        Account ac2 = new Account(Name='TestMap2',Industry='Finance');
        Account ac3 = new Account(Name='TestMap3',Industry='Education');
        
        mapAcc.put(ac1.ID, ac1);
        mapAcc.put(ac2.ID, ac2);
        mapAcc.put(ac3.ID, ac3);
        
        System.debug('Account List:'+ mapAcc.keySet());
        // update mapAcc;
    }
    
    
    
    public static void nestedMapExample1()
    {
        Map<String,Integer> wordDictionary  = new Map<String,Integer>();
        wordDictionary.put('Welcome', 1);
        wordDictionary.put('Hello', 50);
        wordDictionary.put('Bye', 1000);
        
        Map<Integer,List<String>> pageToWordMap  = new  Map<Integer,List<String>>();
        List<String> wordList = new List<String>();
        for(String currword: wordDictionary.keySet())
        {
            Integer currePage = wordDictionary.get(currword);
            if(!pageToWordMap.containsKey(currePage))
            {
                pageToWordMap.put(currePage, new List<String>());
            }
            pageToWordMap.get(currePage).add(currword);
            
        }
        System.debug('Nested Map:'+pageToWordMap);
        System.debug('Word Dictionary:'+wordDictionary);
    }
    
    
}