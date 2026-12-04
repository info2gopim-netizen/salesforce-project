public class LogicalInterviewQuestions 
{
    public static void evenOrOddNumbers(Integer num)
    {
        for(Integer i = 0;i < num;i++)
        {
            if(math.mod(i, 2) == 0)
            {
                System.debug('Even Numbers are '+ i);
            }
            
            System.debug('Odd Numbers: '+ i);
        }
        
    }
    
    public static void primNumbersDemo(Integer num)
    {
        System.debug('Prime numbers between 1 and '+num);
        for(Integer i = 0;i < num;i++)
        {
            boolean isPrime = true;
            for(integer j = 2;j < i ;j++)
            {
                if(math.mod(i,j) == 0)
                {
                    isPrime = false;
                    break;
                }
            } 
            if(isPrime)
            {
                System.debug('Prime numbers is : '+ i);
            }
        } 
    }
    
    public Static void isLeapYear(Integer yesarNum)
    {
        Boolean isLeapYear = false;
        
        if(math.mod(yesarNum,4) == 0 || math.mod(yesarNum, 400) == 0)
        {
            isLeapYear = true;
        }
        
        if(isLeapYear)
        {
            System.debug('Yes given number is Leap Year');
        }
        
    }
    
    public Static void printListOfLeapYears(Integer num)
    {
        for(Integer i = 0 ; i < num ; i++)
        {
            if(math.mod(i,4) == 0 || math.mod(i, 400) == 0)
            {
                System.debug('List of Lepa year is -->  '+ i);
            }
        }
    }
    
     public Integer swapNumberresult;
    
    public static void swapTwoNumbers(Integer a,Integer b)
    {
          System.debug('Before Swapping a value -->'+ a +'   b value -->'+b);
        a = a + b; // 6 + 5 = 11
        b = a - b; // 11 - 5 = 6
        a = a - b; // 11 - 6 = 5
        System.debug('After swaping a value -->'+ a +'  b value -->'+b);
      
    }
    
    public static void fibonacciSeries(Integer num)
    {
        Integer f1 = 0;
        Integer f2 = 1;
        Integer nextNum = 0;
        for(Integer i = 0;i < num;i++)
        {
            nextNum = f1 + f2; 
            f1 = f2;
            f2 = nextNum;
            System.debug('Values of fibonacci series: '+ nextNum);
        } 
    }
    
}