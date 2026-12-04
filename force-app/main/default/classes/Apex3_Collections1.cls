public class Apex3_Collections1 
{
    
    public static void listDemo1()
    {
        List<String> listObj = new List<String>{'Pranav','Marri'};
            listObj.add(String.valueOf(10));
        listObj.add('gopi');
        
        System.debug('String List result>>>'+ listObj);
        
        //Arrays in Apex are synonymous with lists
        Integer[] intlistObj = new List<Integer>();
        // intlistObj.add(Integer.valueOf('we'));  //System.TypeException: Invalid integer: we
        intlistObj.add(20);
        intlistObj.add(30);
        
        
        System.debug('Integer List result>>>'+ intlistObj);
    }
    
    public static void listDemo2()
    {
        Integer[] myList = new List<Integer>{10, 20};
            // Modify the value of the first element
            // using the array notation
            myList[0] = 15;
        // or using the set method
        myList.set(0,15);
        System.debug ('Updated value:' + myList[0]);
        // Return the size of the list
        System.debug ('List size: ' + myList.size());
    }
    
    public static void setDemo()
    {
        Set<String> listString = new Set<String>();
        listString.add('abc');
        listString.add('abc');// adding duplicate elment but in result it won't display
        system.debug('set of string>>>>>'+listString);
        
        Set<String> s = new Set<String>{'a','b','c'};
            // Because c is already a member, nothing will happen.
            s.add('c');
        s.add('d');
        if (s.contains('b')) {
            System.debug ('I contain b and have size ' + s.size());
        }
        
    }
    
    public static void mapDemo()
    {
        Map<Integer,String> mapObj = new Map<Integer,String>{1=>'gopi',2=>'Marri'};
            System.debug('Map Details>>'+ mapObj.get(1));
        
        Map<String,String> myStrings = new Map<String,String>{'a'=>'apple','b'=>'bee'};
            System.debug(myStrings.get('a'));
        
        Map<Integer,String> employeeAddresses = new Map<Integer,String>();
        employeeAddresses.put (1, '123 Sunny Drive, San Francisco, CA');
        employeeAddresses.put (2, '456 Dark Drive, San Francisco, CA');
        System.debug('Address for employeeID 2: ' + employeeAddresses.get(2));
        
        for(Integer keyVal : employeeAddresses.keySet())
        {
            System.debug('get Name by Key>>>'+employeeAddresses.get(keyVal));
        }
        
    }
    
    
    
    
    
}