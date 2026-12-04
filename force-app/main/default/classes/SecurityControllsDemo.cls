/* This class is used to test multiple methods with Security Controlls */
public class SecurityControllsDemo {
    
    public static void createStudent(){
        
        Student__c stdObj = new Student__c();
        stdObj.Firstname__c = 'Gopi';
        stdObj.LastName__c = 'Marri';
        try{
            insert stdObj;        
            System.debug('Student Id ==> '+ stdObj.Id);
        }catch(Exception e){
            System.debug('Error occured due to -->'+ e.getMessage());
        }
        
    }
}