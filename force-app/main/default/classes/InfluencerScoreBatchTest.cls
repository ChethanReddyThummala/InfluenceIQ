@IsTest
private class InfluencerScoreBatchTest {

    @IsTest
    static void testBatchScoreCalculation() {

        Influencer__c influencer = new Influencer__c(
            Name = 'Batch Test Influencer',
            Engage__c = 30,
            Follower_Growth_Score__c = 50,
            Audience__c = 25,
            Campaign_ROI__c = 25
        );

        insert influencer;

        Test.startTest();
        Database.executeBatch(new InfluencerScoreBatch(), 200);
        Test.stopTest();

        Influencer__c result = [
            SELECT Influence__c
            FROM Influencer__c
            WHERE Id = :influencer.Id
        ];

        System.assertEquals(
            Decimal.valueOf('31.50'),
            result.Influence__c,
            'Batch should calculate and save the correct influence score.'
        );
    }
}