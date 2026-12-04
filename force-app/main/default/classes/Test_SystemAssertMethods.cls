@isTest
public class Test_SystemAssertMethods 
{
    public static Integer year = 2018;
    public static boolean isYear2018()
    {
        return (Year==2018 ? true : false); 
    } 
    static testMethod void systemAssertTest()
    {
        Integer i = 0;
        Integer j = 1;
        System.assertEquals(1, j);
        System.assertNotEquals(i, j);   
        System.Assert(isYear2018());
    }
    
    static testMethod void isRunningTestDemo()
    {
        Boolean error = true; 
        if (Test.isRunningTest()) 
        { 
            error  = false; 
        } 
        if (error) 
        { 
            System.debug('There is Some Problem Please Clean Up');
        }
    }
 
}