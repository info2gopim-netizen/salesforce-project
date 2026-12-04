@IsTest
private class OpportunityPriorityBoardControllerTest {

    @IsTest
    static void returnsTenOpportunitiesHighestScoreFirst() {
        String stageName = [
            SELECT MasterLabel
            FROM OpportunityStage
            WHERE IsActive = TRUE
            LIMIT 1
        ].MasterLabel;

        List<Opportunity> opportunities = new List<Opportunity>();
        for (Integer score = 1; score <= 12; score++) {
            opportunities.add(new Opportunity(
                Name = 'Priority Opp ' + score,
                StageName = stageName,
                CloseDate = Date.today().addDays(score),
                Amount = score * 1000,
                Priority_Score__c = score
            ));
        }
        opportunities.add(new Opportunity(
            Name = 'Unscored Opp',
            StageName = stageName,
            CloseDate = Date.today().addDays(30),
            Amount = 500,
            Priority_Score__c = null
        ));
        insert opportunities;

        Test.startTest();
        List<Opportunity> results = OpportunityPriorityBoardController.getTopOpportunities();
        Test.stopTest();

        Assert.areEqual(10, results.size(), 'The board shows only the top 10 opportunities.');
        Assert.areEqual(12, Integer.valueOf(results[0].Priority_Score__c), 'The highest score is first.');
        Assert.areEqual(3, Integer.valueOf(results[9].Priority_Score__c), 'The tenth row is the tenth-highest score.');
        for (Integer index = 0; index < results.size() - 1; index++) {
            Assert.isTrue(
                results[index].Priority_Score__c >= results[index + 1].Priority_Score__c,
                'Scores are in descending order.'
            );
        }
        Assert.areEqual('Priority Opp 12', results[0].Name);
        Assert.areEqual(stageName, results[0].StageName);
        Assert.areEqual(12000, Integer.valueOf(results[0].Amount));
        Assert.areEqual(Date.today().addDays(12), results[0].CloseDate);
    }
}