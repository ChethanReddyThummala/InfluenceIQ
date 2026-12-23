public class InfluencerScoringService {

    // Custom exception
    public class ScoringException extends Exception {}

    // Method 1: Calculate weighted influencer score
    public static Decimal calculateScore(
        Influencer__c influencer
    ) {

        if (influencer == null) {
            throw new ScoringException(
                'Influencer record cannot be null.'
            );
        }

        // Get Default Custom Metadata
        Influencer_Scoring_Weights__mdt weights =
            Influencer_Scoring_Weights__mdt.getInstance('Default');

        if (weights == null) {
            throw new ScoringException(
                'Default scoring metadata record not found.'
            );
        }

        // Validate weights
        if (weights.Engagement_Weight__c == null ||
            weights.Growth_Weight__c == null ||
            weights.Audience_Fit_Weight__c == null ||
            weights.ROI_Weight__c == null) {

            throw new ScoringException(
                'Scoring weights are missing.'
            );
        }

        Decimal totalWeight =
            weights.Engagement_Weight__c +
            weights.Growth_Weight__c +
            weights.Audience_Fit_Weight__c +
            weights.ROI_Weight__c;

        if (totalWeight != 1.00 ||
            weights.Engagement_Weight__c < 0 ||
            weights.Growth_Weight__c < 0 ||
            weights.Audience_Fit_Weight__c < 0 ||
            weights.ROI_Weight__c < 0) {

            throw new ScoringException(
                'Invalid scoring weights.'
            );
        }

        // Validate input fields
        if (influencer.Engage__c == null ||
            influencer.Follower_Growth_Score__c == null ||
            influencer.Audience__c == null ||
            influencer.Campaign_ROI__c == null) {

            throw new ScoringException(
                'One or more influencer scores are missing.'
            );
        }

        // Read normalized scores
        Decimal engagement = influencer.Engage__c;
        Decimal growth = influencer.Follower_Growth_Score__c;
        Decimal audience = influencer.Audience__c;
        Decimal roi = influencer.Campaign_ROI__c;

        // Validate score ranges
        if (engagement < 0 || engagement > 100 ||
            growth < 0 || growth > 100 ||
            audience < 0 || audience > 100 ||
            roi < 0 || roi > 100) {

            throw new ScoringException(
                'All scores must be between 0 and 100.'
            );
        }

        // Calculate final weighted score
        Decimal finalScore =
            (engagement * weights.Engagement_Weight__c) +
            (growth * weights.Growth_Weight__c) +
            (audience * weights.Audience_Fit_Weight__c) +
            (roi * weights.ROI_Weight__c);

        return finalScore.setScale(
            2,
            RoundingMode.HALF_UP
        );
    }

    // Method 2: Calculate and update individual influencer
    public static Decimal updateInfluencerScore(
        Id influencerId
    ) {

        if (influencerId == null) {
            throw new ScoringException(
                'Influencer ID cannot be null.'
            );
        }

        Influencer__c influencer = [
            SELECT Id,
                   Engage__c,
                   Follower_Growth_Score__c,
                   Audience__c,
                   Campaign_ROI__c,
                   Influence__c
            FROM Influencer__c
            WHERE Id = :influencerId
            LIMIT 1
        ];

        Decimal result = calculateScore(influencer);

        influencer.Influence__c = result;

        update influencer;

        System.debug('Influencer ID: ' + influencerId);
        System.debug('Final Influence Score: ' + result);

        return result;
    }

    // Method 3: Bulk influencer score recalculation
    public static void updateInfluencerScores(
        List<Influencer__c> influencers
    ) {

        if (influencers == null || influencers.isEmpty()) {
            return;
        }

        List<Influencer__c> recordsToUpdate =
            new List<Influencer__c>();

        // Calculate scores for all records
        for (Influencer__c influencer : influencers) {

            try {

                Decimal result = calculateScore(influencer);

                influencer.Influence__c = result;

                recordsToUpdate.add(influencer);

            } catch (ScoringException e) {

                System.debug(
                    LoggingLevel.ERROR,
                    'Scoring failed for record ' +
                    influencer.Id + ': ' + e.getMessage()
                );
            }
        }

        // Perform bulk database update
        if (!recordsToUpdate.isEmpty()) {

            Database.SaveResult[] results =
                Database.update(recordsToUpdate, false);

            // Check individual update results
            for (Integer i = 0; i < results.size(); i++) {

                if (!results[i].isSuccess()) {

                    System.debug(
                        LoggingLevel.ERROR,
                        'Update failed for record ' +
                        recordsToUpdate[i].Id + ': ' +
                        results[i].getErrors()[0].getMessage()
                    );
                }
            }
        }
    }
}