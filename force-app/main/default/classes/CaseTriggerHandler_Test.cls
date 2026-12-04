@isTest
public class CaseTriggerHandler_Test {
    
    private static testMethod void createChildCases()
    {
        Test.startTest();
        //Create Parent Case
        Case parentcasObj = new Case(Status = 'New',Priority = 'Medium',Origin = 'Phone',Type='Mechanical',Subject='CaseTest');
        insert parentcasObj;
        
        //Create Child Case
        Case childCaseObj = new Case(Status = 'New',Priority = 'Medium',Origin = 'Phone',Type='Mechanical',Subject='CaseTest',ParentId =parentcasObj.Id);
        insert childCaseObj;
        
        parentcasObj.Status = 'Closed';
        update parentcasObj;
        
        Test.stopTest();
    }
    
}