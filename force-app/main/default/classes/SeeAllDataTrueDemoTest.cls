/**If we are defining a test class with @isTest(SeeAllData=false) then we cannot access data in test class from the database under 
 * all method present in the test class. Under this case annotating a method with @isTest(SeeAllData=true) would not be 
 * ignored and you can access database data inside this method.*/

@isTest(seeAllData=false)
public class SeeAllDataTrueDemoTest {
    
    @isTest(seeAllData=true) static void getAllAccountData(){
        List<Contact> consList = [SELECT Name FROM Contact LIMIT 3];
        System.debug('seeAllData=true response ***'+ consList);
    }
    
    @isTest(seeAllData=false) static void getAllAccountData1(){
        List<Contact> consList = [SELECT Name FROM Contact LIMIT 3];
        System.debug('seeAllData=false response ***'+ consList);
        //Accessing contact from database although @isTest(SeeAllData=false) is applied for class but it will get ignored.
    }
}