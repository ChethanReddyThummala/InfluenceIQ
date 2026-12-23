
@IsTest
public class InfluencerScoringServiceTest {

    @TestSetup
    static void setupTestData() {

        Influencer_Scoring_Weights__mdt weights =
            Influencer_Scoring_Weights__mdt.getInstance('Default');

        System.assertNotEquals(
            null,
            weights,
            'Default scoring metadata must exist.'
        );
    }

    private static Influencer__c createInfluencer() {

        Influencer__c influencer = new Influencer__c();

        influencer.Name = 'Test Influencer';
        influencer.Engage__c = 30;
        influencer.Follower_Growth_Score__c = 50;
        influencer.Audience__c = 25;
        influencer.Campaign_ROI__c = 25;

        insert influencer;

        return influencer;
    }

    @IsTest
    static void testCalculateScore() {

        Influencer__c influencer = createInfluencer();

        Test.startTest();
        Decimal score =
            InfluencerScoringService.calculateScore(influencer);
        Test.stopTest();

        System.assertEquals(
            Decimal.valueOf('31.50'),
            score
        );
    }

    @IsTest
    static void testUpdateInfluencerScore() {

        Influencer__c influencer = createInfluencer();

        Test.startTest();
        Decimal score =
            InfluencerScoringService.updateInfluencerScore(
                influencer.Id
            );
        Test.stopTest();

        Influencer__c updatedInfluencer = [
            SELECT Influence__c
            FROM Influencer__c
            WHERE Id = :influencer.Id
        ];

        System.assertEquals(Decimal.valueOf('31.50'), score);
        System.assertEquals(
            Decimal.valueOf('31.50'),
            updatedInfluencer.Influence__c
        );
    }

    @IsTest
    static void testNullInfluencer() {

        try {
            InfluencerScoringService.calculateScore(null);
            System.assert(false, 'Expected ScoringException.');
        }
        catch (InfluencerScoringService.ScoringException e) {
            System.assert(e.getMessage().contains('cannot be null'));
        }
    }

    @IsTest
    static void testNullInfluencerId() {

        try {
            InfluencerScoringService.updateInfluencerScore(null);
            System.assert(false, 'Expected ScoringException.');
        }
        catch (InfluencerScoringService.ScoringException e) {
            System.assert(e.getMessage().contains('cannot be null'));
        }
    }

    @IsTest
    static void testScoreRecalculationAfterUpdate() {

        Influencer__c influencer = createInfluencer();

        Test.startTest();

        influencer.Engage__c = 80;
        update influencer;

        Test.stopTest();

        Influencer__c updatedInfluencer = [
            SELECT Influence__c
            FROM Influencer__c
            WHERE Id = :influencer.Id
        ];

        System.assertEquals(
            Decimal.valueOf('46.50'),
            updatedInfluencer.Influence__c
        );
    }

    @IsTest
    static void testAllScores100() {

        Influencer__c influencer = createInfluencer();

        influencer.Engage__c = 100;
        influencer.Follower_Growth_Score__c = 100;
        influencer.Audience__c = 100;
        influencer.Campaign_ROI__c = 100;

        Test.startTest();
        Decimal score =
            InfluencerScoringService.calculateScore(influencer);
        Test.stopTest();

        System.assertEquals(Decimal.valueOf('100.00'), score);
    }

    @IsTest
    static void testAllScoresZero() {

        Influencer__c influencer = createInfluencer();

        influencer.Engage__c = 0;
        influencer.Follower_Growth_Score__c = 0;
        influencer.Audience__c = 0;
        influencer.Campaign_ROI__c = 0;

        Test.startTest();
        Decimal score =
            InfluencerScoringService.calculateScore(influencer);
        Test.stopTest();

        System.assertEquals(Decimal.valueOf('0.00'), score);
    }

    @IsTest
    static void testMixedScores() {

        Influencer__c influencer = createInfluencer();

        influencer.Engage__c = 90;
        influencer.Follower_Growth_Score__c = 80;
        influencer.Audience__c = 95;
        influencer.Campaign_ROI__c = 85;

        Test.startTest();
        Decimal score =
            InfluencerScoringService.calculateScore(influencer);
        Test.stopTest();

        System.assertEquals(Decimal.valueOf('88.00'), score);
    }
}
