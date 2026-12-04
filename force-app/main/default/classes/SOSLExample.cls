public class SOSLExample {
    
    List<List<SObject>> accs {set;get;}
    
    public void staticResult()
    {
			accs = [FIND 'sf*' IN ALL FIELDS RETURNING Account(Name, Industry LIMIT 2),Contact(FirstName,LastName)];        
    }
    
     public void dynamicResult()
     {
         
     }

}