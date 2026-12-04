public class UserRecordAccessChecker {
    public static Boolean hasEditAccess(Id userId, Id recordId) {  
        String currentUserId = '0050o00000XMkEcAAL';//UserInfo.getUserId();  
        List<Id> listRecordId = new List<Id>();
        try {  
            List <Account> a = new List <Account>(); 
            List <User> u = new List <User>(); 
            List <ID> sRecordIDs = new List <ID>(); 
            a = [select id from Account]; system.debug('>>>'+a.size()); 
            u = [select id from User]; 
            system.debug('>>>'+u.size()); 
            for(Account c : a) 
            { 
                UserRecordAccess i =null; i = [SELECT RecordID FROM UserRecordAccess 
                                               WHERE UserId=:currentUserId 
                                               AND RecordID=: c.id AND HasReadAccess = True]; 
                sRecordIDs.add(i.id); 
            } 
            system.debug('>>>'+ sRecordIDs.size()); 
            system.debug('>>>'+ sRecordIDs); 
            return true;
        } catch (Exception e) {  
            // Handle any exceptions  
            System.debug('Error checking record access: ' + e.getMessage());  
            return false;  
        }  
    }  
}