public class LoggerDemo {
    
     public static void insertAccountDemo() {
        try{
           Account acctObj = new Account();
           acctObj.Type = '';
            insert acctObj;
        }catch(Exception ex){
            GFC_Logger.logException(ex, 'LoggerDemo', null, null);
           // GFC_Logger.log();
            throw ex; 
        } 
    }

}