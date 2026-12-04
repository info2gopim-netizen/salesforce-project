global class Integration_AccountManager {
    
    webservice static String createAccount(String accName,String phone, Integer numberOfEmp) {
        String accoutCreationStatus;        
        try{
            Account acctObj = new Account();
            acctObj.Name = accName;
            acctObj.Phone = phone;
            acctObj.NumberOfEmployees = numberOfEmp;
            insert acctObj;
            accoutCreationStatus = 'Account created succesfully!!'+ acctObj.Id;
        } catch(Exception exp){
            accoutCreationStatus = 'Account creation failed due to !!'+ exp.getMessage() +' at Line Number '+exp.getLineNumber();
        }
        return accoutCreationStatus;
        
    }
    
}
/* String result = Integration_AccountManager.createAccount('Test','9878987675',12); */