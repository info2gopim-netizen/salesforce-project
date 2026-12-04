public with sharing class dbp_UserManagementController {

    public class AccountRow {
        @AuraEnabled public Id id;
        @AuraEnabled public String name;
        public AccountRow(Account a) {
            id = a.Id;
            name = a.Name;
        }
    }

    @AuraEnabled(cacheable=true)
    public static List<AccountRow> getAccountsByPrefix(String prefix, Integer limitSize) {
        // Basic validation
        if (String.isBlank(prefix)) return new List<AccountRow>();

        prefix = prefix.trim();

        // Expect single letter (A-Z) OR '0-9'
        if (prefix != '0-9' && prefix.length() != 1) {
            return new List<AccountRow>();
        }

        Integer lim = (limitSize == null || limitSize <= 0 || limitSize > 200) ? 50 : limitSize;

        List<Account> results;

        if (prefix == '0-9') {
            // Names starting with a digit 0..9
            results = [
                SELECT Id, Name
                FROM Account
                WHERE Name LIKE '0%'
                   OR Name LIKE '1%'
                   OR Name LIKE '2%'
                   OR Name LIKE '3%'
                   OR Name LIKE '4%'
                   OR Name LIKE '5%'
                   OR Name LIKE '6%'
                   OR Name LIKE '7%'
                   OR Name LIKE '8%'
                   OR Name LIKE '9%'
                ORDER BY Name
                LIMIT :lim
            ];
        } else {
            String p = String.escapeSingleQuotes(prefix);
            // Case-insensitive in most Salesforce orgs for Text fields
            results = [
                SELECT Id, Name
                FROM Account
                WHERE Name LIKE : (p + '%')
                ORDER BY Name
                LIMIT :lim
            ];
        }

        List<AccountRow> rows = new List<AccountRow>();
        for (Account a : results) rows.add(new AccountRow(a));
        return rows;
    }
}