public class ApexShareRecordDemo {
    
    public static void dynamicAccessToStudentRecords()
    {
        Student__Share testStdnt = new Student__Share();
        testStdnt.ParentId = 'a020o00000xh6tdAAA'; //RecordId
        testStdnt.UserOrGroupId = '0050o00000XMkFQ'; //UserId which you want to share
        testStdnt.RowCause = Schema.Student__Share.RowCause.Manual;
        //testStdnt.AccessLevel = 'Read';
        testStdnt.AccessLevel = 'Edit';
        insert testStdnt;
        
    }
    
    public static void dynamicAccessToStudentGroupWithRolesRecords()
    {
        Student__Share testStdnt = new Student__Share();
        testStdnt.ParentId = 'a020o00000xh88H';
        testStdnt.UserOrGroupId = '00G0o0000043liB';
        testStdnt.AccessLevel = 'Read';
        testStdnt.AccessLevel = 'Edit';
        insert testStdnt;
        
    }
    
   /*
    *trigger AccountTrigger on Account (after insert, after update) {
	List<AccountShare> shareList = new List<AccountShare>();

	for(Account acc : Trigger.new){
		AccountShare accountShare = new AccountShare();
		accountShare.AccountId = acc.Id;
		accountShare.UserOrGroupId = groupId;
		accountShare.AccountAccessLevel = 'Edit';
		accountShare.ContactAccessLevel = 'Edit';
		accountShare.CaseAccessLevel = 'Edit';
		accountShare.OpportunityAccessLevel = 'Edit';
		shareList.add(accountShare);
	}

	insert shareList;
}*/
}