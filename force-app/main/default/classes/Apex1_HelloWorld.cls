public class Apex1_HelloWorld {
    
    //Static method test
    public static void sayHi()
    {
        System.debug('Welcome to salesforce apex classes>>>>'+System.today());
    }
    
    //Non-static method test
    public void sayHello()
    {
        System.debug('I am from non-static method hello>>>'+System.now());
    }
    
    //Method with return type as String
    public String returnHello()
    {
        String text = 'hello';
        return text;
    }

     //Method with params
    public static String returnHello(String cityName)
    {
        System.debug('cityname>>>'+ cityName);
        return cityName;
    }
}

/** Invoke From Ananymous block**
Apex1_HelloWorld.sayHi();
Apex1_HelloWorld helloObj = new Apex1_HelloWorld();
helloObj.sayHello();
System.debug('Return Helllo'+ helloObj.returnHello());
Apex1_HelloWorld.returnHello('Bangalore');
*/