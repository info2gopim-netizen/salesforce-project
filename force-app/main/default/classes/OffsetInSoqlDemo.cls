/* How to use Offset in Visulaforce Page and SOQL */
public class OffsetInSoqlDemo {
    
    public List<Student__c> listStdnt{set;get;}
    public List<Student__c> offsetList{set;get;}
        
    public OffsetInSoqlDemo()
    {
        listStdnt = [SELECT Name__C,Gender__C,Email__c,DOB__c FROM Student__c LIMIT 7];
    }
    
    public void getOffSetStudentRecords()
    {
         offsetList = [SELECT Name__C,Gender__C,Email__c,DOB__c FROM Student__c OFFSET 7];
    }

}