/* execute the below code from anonymous block
*  account acc = new Account();
acc.name = 'raju';
SwitchCaseDemo.switchDemo(acc);
*/
public class SwitchCaseDemo 
{
    public static void switchDemoWith_WeekDay(Integer dayNum)
    {
        Integer dayVal = dayNum;
        switch on dayVal
        {
            when 1
            {
                System.debug('Today is Monday');
            }
            when 2
            {
                System.debug('Today is Tuesday');
            }
            when 3
            {
                System.debug('Today is Wednesday');
            }
            when 4
            {
                System.debug('Today is Thursday');
            }
            when 5
            {
                System.debug('Today is Firday');
            }
            when 6
            {
                System.debug('Today is Saturday');
            }
             when null
            {
                System.debug('Today is Sunday');
            }
            when else
            {
                System.debug('Default is Sunday.');
            }
        }
        
    }
    public static void switchDemo(SObject so)
    {
        switch on so
        {
            when Account a 
            {
                System.debug('I am from Account'+ a);
            }
            when Contact c 
            {
                System.debug('I am from Contact'+ c);
            }
            when null 
            {
                System.debug('I am from null block');
            }
            when else
            {
                System.debug('Default value block');
            }
        }
    }
    
    public static void withoutSwitchDemo(SObject sobj)
    {
        if(sobj instanceof Account)
        {
            Account a = (Account)sobj;
            System.debug('I am from Account'+ a);
        }
        else if(sobj instanceof Account)
        {
            Contact c = (Contact)sobj;
            System.debug('I am from contact'+ c);
        }
        else
        {
            System.debug('Default value block');
        }
    }
}