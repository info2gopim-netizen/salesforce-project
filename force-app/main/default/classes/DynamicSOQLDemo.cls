/*VISUALFORCE PAGE TO DISPLAY ACCOUNT INFORMATION BASED ON USER INPUT.*/
public class DynamicSOQLDemo {
    
    public String inputText {set;get;}
    public List<Student__c> listStudent{set;get;}
        
    public DynamicSOQLDemo()
    {
         listStudent = new List<Student__c>();
    }
    
    public void getStudentDetails()
    {
        listStudent = [SELECT Name__C,Gender__C,Email__c,DOB__c FROM Student__c WHERE Name__C =:inputText];
        
    }
    
}