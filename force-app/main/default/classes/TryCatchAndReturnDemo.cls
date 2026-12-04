public class TryCatchAndReturnDemo {
    // Method to fetch an Account by its ID
    public static List<Account> getAccountById(String accountId) {
        List<Account> lisAccts = new List<Account>();
        try {
            // Attempt to retrieve the Account record by ID
            Account acct = [SELECT Id, Name, Industry FROM Account WHERE Id = :accountId LIMIT 1];
            lisAccts.add(acct);
        } catch (Exception e) {
            // Log the exception and return an empty list if an error occurs
            System.debug('An error occurred while fetching the account: ' + e.getMessage());
            return lisAccts;
        }
        return lisAccts; // Return the list of Account objects (empty list if an error occurred)
    }
}

/*List<Account> listAcct=TryCatchAndReturnDemo.getAccountById([SELECT Id FROM Account LIMIT 1].Id);
System.debug(listAcct); */