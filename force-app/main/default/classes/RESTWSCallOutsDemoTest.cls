@isTest
public class RESTWSCallOutsDemoTest {
    
    public static testMethod void invokeAnimalsService(){
        
        Test.setMock(HttpCalloutMock.class, new RESTWSCallOutsDemoMock()); //Invoke mock callout class
        HttpResponse response =  RESTWSCallOutsDemo.getListOfAnimals();
        // Verify that the response received contains fake values
        String contentType = response.getHeader('Content-Type');
        System.assert(contentType == 'application/json');
        String actualValue = response.getBody();
        System.debug(response.getBody());
        String expectedValue = '{"animals": ["majestic badger", "fluffy bunny", "scary bear", "chicken", "mighty moose"]}';
        System.assertEquals(actualValue, expectedValue);
        System.assertEquals(200, response.getStatusCode());
        
    }
    
    public static testMethod void invokeAnimalsServiceError(){
        try{
            HttpResponse response =  RESTWSCallOutsDemo.getListOfAnimals();
        }
        catch(Exception e){
            
        } 
    }
}