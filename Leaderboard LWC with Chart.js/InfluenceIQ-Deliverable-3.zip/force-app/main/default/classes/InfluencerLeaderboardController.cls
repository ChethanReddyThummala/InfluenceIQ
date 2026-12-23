public with sharing class InfluencerLeaderboardController {

    @AuraEnabled(cacheable=true)
    public static List<Influencer__c> getLeaderboard() {

        return [
            SELECT Id,
                   Name,
                   Influence__c,
                   Fo__c,
                   Engage__c,
                   Platform__c,
                   Nic__c
            FROM Influencer__c
            ORDER BY Influence__c DESC NULLS LAST
            LIMIT 10
        ];
    }
}