public class DMLOptionsDemo {
    
    public static void dupicateRuleHeaderDemo(){
        
        Database.DMLOptions dmlOpt = new Database.DMLOptions();
        dmlOpt.DuplicateRuleHeader.AllowSave = false; //If value is true it will allow duplicates else it will not allow duplicate accounts
        Account duplicateAccount = new Account(Name='dupe');
        Database.SaveResult sr = Database.insert(duplicateAccount, dmlOpt);
        if (sr.isSuccess()) {
            System.debug('Duplicate account has been inserted in Salesforce!');
        }else{
             System.debug('Duplicate account insertion failed');
        }
        
    }
    
}