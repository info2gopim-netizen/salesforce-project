public class SET_DuplicateElementsCheck
{
    public static void duplicateElementsCheck()
    {
        List<string> listnumbers = new List<String>{'one','two','three','one','two'};
        Set<String> duplicateNumbers = new Set<String>();
        Set<String> addlisttoset = new Set<String>();
        // addlisttoset.addAll(listnumbers);
        for(String s : listnumbers)
        {
            if(addlisttoset.add(s) == false )
            {
                duplicateNumbers.add(s);
            }
            
        }
        System.debug('Original list elements ==> '+listnumbers);
        System.debug('Set elements ==> '+addlisttoset);
        System.debug('Duplicate numbers are :  ==> '+ duplicateNumbers );
    }
    
}