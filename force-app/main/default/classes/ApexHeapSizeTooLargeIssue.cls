public class ApexHeapSizeTooLargeIssue {
    
    /*This example shows an incorrect use of collections. 
The List baseList, the value of SampleMap and the List tempList are pointing to the same memory address. As a result, the heap size doubles with each iteration of the loop.*/
    public static void heapCheckIssue() {
        
        String tStr = 'aaaaa bbbbb ccccc ddddd eeeeee fffff ggggg 11111 22222 33333 44444';
        List<String> baseList = tStr.split(' ');
        List<String> bigList = baseList;
        Map<integer, List<String>> SampleMap = new Map<integer, List<String>>();
        SampleMap.put(1, bigList);
        system.debug('**bigList: ' + bigList.size());
        for (integer i=0; i<50; i++) {
            List<String> tempList = new List<String>();
            tempList = SampleMap.get(1);
            system.debug('**For Loop bigList: ' + bigList.size());
            bigList.addAll(tempList);
        }
        system.debug('**FINAL LIST SIZE IS '+bigList.size());
    }
    /*In the below example, the heap size does not get too large because we are using a new List to store the value of tempList in each iteration and then appending the list, instead of using bigList variable.
*/
    public static void heapCheckSuccess() {
        String tStr = 'aaaaa bbbbb ccccc ddddd eeeeee fffff ggggg 11111 22222 33333 44444';
        List<String> baseList = tStr.split(' ');
        List<String> bigList = baseList;
        Map<integer, List<String>> SampleMap = new Map<integer, List<String>>();
        SampleMap.put(1, bigList);
        
        List<string> myList = new list<string>(); //Declare a new list    
        for (integer i=0; i<50; i++) {
            List<String> tempList = new List<String>();
            tempList = SampleMap.get(1);
            system.debug('templist: ' + tempList.size());
            //system.debug(' bigList: ' + bigList.size());
            myList.addall(tempList); //original code is  bigList.addall(tempList);
        }
        
        system.debug('**FINAL LIST SIZE OF bigList IS '+ bigList.size());
        system.debug('**myList IS '+mylist.size());
    }
    
    
}