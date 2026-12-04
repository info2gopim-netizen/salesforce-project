public class Apex2_PrimitiveDataTypes {
    
    
    public static void stringDemo()
    {
        String deafultStringVal;
        String nameValue = 'hello SFDC';
        String nameValue1 = 'HELLO SFDC';
        String sayHello = 'Welcome to Cloud';
        //Comaring two string values to test SFDC case insenstive scenario
        System.debug('Both values are same >>>'+nameValue == nameValue1);
        System.debug('Both values are same >>>'+nameValue == sayHello);
        
        
        
        //Typecasting from Date to String
        Date myDate = Date.today();
        String myString = String.valueOf(myDate);
        System.debug('Return String Type casted Date>>>'+ myString);
        
        //Regular expressions with string
        String x = 'The !welcome! togopi !world!.';
        System.debug (x.endsWith('.'));
        System.debug (x.length());
        System.debug (x.substring(5,10));
        System.debug (x.replaceAll ('!(.*?)!', '$1'));
        
        //Second regular expression
        
        String numbers1 = 'y z d 5 abd';
        String regExp = '[a-zA-Z]';
        String replacement = '1';
        String numbers2 = numbers1.replaceAll(regExp, replacement);
        System.debug('Regular expression Result>>> '+ numbers2);
        System.assertEquals('1 1 1 5 111', numbers2);      
        /*
Character classes
[abc]	a, b, or c (simple class)
[^abc]	Any character except a, b, or c (negation)
[a-zA-Z]	a through z or A through Z, inclusive (range)
[a-d[m-p]]	a through d, or m through p: [a-dm-p] (union)
[a-z&&[def]]	d, e, or f (intersection)
[a-z&&[^bc]]	a through z, except for b and c: [ad-z] (subtraction)
[a-z&&[^m-p]]	a through z, and not m through p: [a-lq-z](subtraction) */
    }
    
    public static void dateAndTimeDemo()
    {
        
        Date myDate = Date.newinstance(1960, 2, 17);
        Time myTime = Time.newInstance(18, 30, 2, 20);
        System.debug(myDate);
        System.debug(myTime);
        
        Datetime dtTimeObj = Datetime.newInstance(myDate, myTime);
        System.debug('Combining Both Date and Time>>>'+ dtTimeObj);
        
        Datetime myDateTime = Datetime.now();
        Date today = Date.today();
        System.debug('Today Date >>>'+ today);
        
        Time t = DateTime.now().time();
        System.debug('Time Now >>>'+ t);
        
        Date myToday = Date.today();
        Date myNext30 = myToday.addDays(30);
        System.debug('myToday = ' + myToday);
        System.debug('myNext30= ' + myNext30);        
    }
    
    public static void booleanDemo()
    {
        boolean isLeapYear = true;
        boolean iamFalse1 = !true;
        boolean iamFalse2 = iamFalse1 && true;
        boolean iamFalse3 = iamFalse1 && iamFalse2;
        
        System.debug(' Result>>>'+ iamFalse1 + iamFalse2 + iamFalse3);
        
        if(isLeapYear)
        {
            System.debug('It\'s a leap Year'); //Escape sequence character
        }else
        {
            System.debug('It\'s not a leap year "Gopi"');
        }
    }
    
    public static void terinaryOperatorDemo()
    {
        //condtion 1
        Boolean isTrue = true;
        String terinaryOpResult = 'You are  '+ (isTrue ? 'great true' : 'small false');  //Syntax for terinary operator X ? Y : Z (If x is true then Y will be the result else z)
        System.debug('Terinary Result>>'+ terinaryOpResult);
        
        //condition 2
        Boolean youWantCreateObject = false;
        
        Account acctObj = (youWantCreateObject ? new Account(Name = 'Delete') : null);
        if(acctObj != null){
            insert acctObj;
            System.debug('AccountId>>'+ acctObj.Id);
        }

        //condition 3
        String name = 'gopi';
        String terInt = (name.contains('gopi11') ? 'Yes' : 'No' );
        system.debug('Result>>>>'+ terInt);
        
    }
    
    public static void integerFamilyDemo()
    {
        Integer defaultInt; Long defaultLong; Double defaulDouble;Decimal defaultDecimal;
        System.debug('All Default values>>Int\n'+defaultInt+'>>defaultLong\n'+defaultLong+'>>defaulDouble\n'+defaultDecimal+'>>Int\n'+defaultDecimal);
        Integer i = 1;
        Long l = 2147483648L;
        Double d = 3.14159;
        Decimal dec = 19.23;
        Integer countMe = Integer.valueof('10') + 20;    //converting string to integer
        
        Decimal decBefore = 19.23;
        Decimal decAfter = decBefore.Divide(100, 3);
        System.debug(decAfter);
        
    }
    
   Enum Season {SUMMER, WINTER, SPRING, FALL}  //Enum declaration 
    public static void enumDemo()
    {
        Season s = Season.WINTER;
        
        if( s == Season.SUMMER)
        {
            System.debug('Write string values >>'+ s);
        }
        else
        {
            System.debug('Not summer'+ Season.values()); //This method returns the values of the Enum as a list of the same Enum type.
        }
        
        System.debug(System.LoggingLevel.values());
        
    }

  }