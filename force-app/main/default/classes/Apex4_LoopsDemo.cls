public class Apex4_LoopsDemo {
    
    public static void whileLoopDemo()
    {
        Integer printNumbers = 1;
        while(printNumbers < 10)
        {
            System.debug('Numbers from 1-10:>>'+ printNumbers);
            printNumbers++;
        }
        
    }
    
    public static void readListUsingWhile()
    {
        Integer printNumbers=0;
        Integer[] myInts = new Integer[]{10,20,30,40,50,60,70,80,90,100};
            
            if(myInts.size() > 0){
                while(printNumbers < myInts.size() )
                {
                    System.debug('Numbers from 1-10:>>'+ myInts[printNumbers]);
                    printNumbers++;
                }
            }
        
    }
    
     public static void whileLoopWithMap()
    {        
        Map<Integer,String> employeeAddresses = new Map<Integer,String>();
        employeeAddresses.put (1, 'Bangalore India');
        employeeAddresses.put (2, 'Amaravathi');
        System.debug('Address for employeeID 2: ' + employeeAddresses.get(2));
        Integer printNumbers = 0;
        if(employeeAddresses.size() > 0)
        {
             while(printNumbers < employeeAddresses.size() )
                {
                    System.debug('while Map details:>>'+ employeeAddresses.get(printNumbers));
                    printNumbers++;
                }
            
        }        
    }
    
    public static void doWhileLoopDemo()
    {
        Integer printNumbers = 1;
        do
        {
            System.debug('Numbers from 1-10:>>'+ printNumbers);
            printNumbers++;
        }
        while(printNumbers < 10);
        
    }
    
    public static void forLoopDemo(){
        //This for loop is used to write the numbers
        for(Integer i = 0 ; i < 10;i++)
        {
            System.debug('String List result>>>'+ i);
        }
        
        //Below for loop is used to read the values from List 
        Integer[] myInts = new Integer[]{10,20,30,40,50,60,70,80,90,100};
            for(Integer val: myInts)
        {
            System.debug('String List result>>>'+ val);
        }
        
        //Below is the for loop for reading SOQL response and do in some operations
        for (Account tmp : [SELECT Id,Industry FROM Account]) {
            // Perform some actions on the single merchandise record.
            System.debug('Account Name==>>>>'+tmp.Industry); 
            // System.debug('Account Name==>>>>'+tmp.Name);  //System.SObjectException: SObject row was retrieved via SOQL without querying the requested field: Account.Name
        }
    }
    
      public static void forLoopWithMap()
    {        
        Map<Integer,String> employeeAddresses = new Map<Integer,String>();
        employeeAddresses.put (1, 'Bangalore India');
        employeeAddresses.put (2, 'Amaravathi');
        System.debug('Address for employeeID 2: ' + employeeAddresses.get(2));
        
        for(Integer keyVal : employeeAddresses.keySet())
        {
            System.debug('get Name by Key'+keyVal+'>'+'Name'+employeeAddresses.get(keyVal));
        }
        
    }
}