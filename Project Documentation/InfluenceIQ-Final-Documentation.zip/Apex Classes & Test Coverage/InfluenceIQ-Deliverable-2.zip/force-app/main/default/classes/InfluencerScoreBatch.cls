public class InfluencerScoreBatch
    implements Database.Batchable<SObject> {

    // Step 1: Retrieve influencer records
    public Database.QueryLocator start(
        Database.BatchableContext context
    ) {

        return Database.getQueryLocator([
            SELECT Id,
                   Engage__c,
                   Follower_Growth_Score__c,
                   Audience__c,
                   Campaign_ROI__c,
                   Influence__c
            FROM Influencer__c
        ]);
    }

    // Step 2: Process influencer records in batches
    public void execute(
        Database.BatchableContext context,
        List<SObject> scope
    ) {

        List<Influencer__c> influencers =
            new List<Influencer__c>();

        for (SObject record : scope) {
            influencers.add((Influencer__c) record);
        }

        InfluencerScoringService.updateInfluencerScores(
            influencers
        );

        System.debug(
            'Processed influencer records: ' +
            influencers.size()
        );
    }

    // Step 3: Finish batch processing
    public void finish(
        Database.BatchableContext context
    ) {

        System.debug(
            'InfluenceIQ nightly batch recalculation completed.'
        );
    }
}