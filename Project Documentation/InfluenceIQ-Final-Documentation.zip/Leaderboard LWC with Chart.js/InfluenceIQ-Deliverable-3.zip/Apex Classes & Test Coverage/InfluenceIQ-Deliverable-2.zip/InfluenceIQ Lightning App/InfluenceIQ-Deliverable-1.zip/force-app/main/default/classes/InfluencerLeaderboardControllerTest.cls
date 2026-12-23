
@IsTest
private class InfluencerLeaderboardControllerTest {

    @IsTest
    static void testLeaderboardSortingAndLimit() {

        List<Influencer__c> influencers = new List<Influencer__c>();

        for (Integer i = 1; i <= 12; i++) {
            influencers.add(new Influencer__c(
                Name = 'Controller Test ' + i,
                Influence__c = i * 10,
                Fo__c = i * 1000
            ));
        }

        insert influencers;

        Test.startTest();
        List<Influencer__c> results =
            InfluencerLeaderboardController.getLeaderboard();
        Test.stopTest();

        System.assertEquals(10, results.size(),
            'Leaderboard should return a maximum of 10 records.');

        System.assertEquals('Controller Test 12', results[0].Name,
            'Highest scoring influencer should appear first.');

        System.assertEquals('Controller Test 3', results[9].Name,
            'Tenth highest scoring influencer should appear last.');
    }
}
