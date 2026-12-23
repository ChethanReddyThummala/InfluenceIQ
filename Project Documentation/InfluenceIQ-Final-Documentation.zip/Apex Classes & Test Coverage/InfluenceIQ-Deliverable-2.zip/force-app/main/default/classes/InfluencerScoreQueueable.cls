public class InfluencerScoreQueueable
    implements Queueable {

    public void execute(QueueableContext context) {

        System.debug(
            'InfluenceIQ Queueable processing started.'
        );

        Database.executeBatch(
            new InfluencerScoreBatch(),
            200
        );

        System.debug(
            'InfluencerScoreBatch has been submitted.'
        );
    }
}