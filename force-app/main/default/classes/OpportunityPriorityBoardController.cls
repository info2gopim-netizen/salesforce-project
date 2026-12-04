/**
 * Reads the ten highest-priority opportunities for the priority board.
 * Field and record access follow the running user.
 */
public with sharing class OpportunityPriorityBoardController {

    private static final Integer TOP_OPPORTUNITY_LIMIT = 10;

    @AuraEnabled
    public static List<Opportunity> getTopOpportunities() {
        try {
            String currencyField = UserInfo.isMultiCurrencyOrganization() ? ', CurrencyIsoCode' : '';
            String query =
                'SELECT Id, Name, StageName, Priority_Score__c, Amount, CloseDate' +
                currencyField +
                ' FROM Opportunity' +
                ' WITH USER_MODE' +
                ' ORDER BY Priority_Score__c DESC NULLS LAST' +
                ' LIMIT :TOP_OPPORTUNITY_LIMIT';
            return Database.query(query);
        } catch (Exception ex) {
            String message = 'Unable to load opportunities. ' + ex.getMessage();
            AuraHandledException handled = new AuraHandledException(message);
            handled.setMessage(message);
            throw handled;
        }
    }
}