public class GetAllApexClasses {
    
    public List<ApexClass> apexClasses {set;get;}
    
     public GetAllApexClasses()
     {
        apexClasses = new List<ApexClass>();
        apexClasses = [SELECT ID,Name from ApexClass];
    }
    
    public void getAllApexClasses()
    {
        apexClasses = [select Name from ApexClass];
    }
   
}