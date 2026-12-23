global class InfluencerScoreScheduler
    implements Schedulable {

    global void execute(SchedulableContext sc) {

        System.debug(
            'InfluenceIQ nightly scoring started.'
        );

        System.enqueueJob(
            new InfluencerScoreQueueable()
        );

        System.debug(
            'InfluenceIQ Queueable job submitted.'
        );
    }
}