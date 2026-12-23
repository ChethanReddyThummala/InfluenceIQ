@IsTest
private class InfluencerScoreAutomationTest {

    @IsTest
    static void testQueueableExecution() {

        Test.startTest();

        Id jobId = System.enqueueJob(
            new InfluencerScoreQueueable()
        );

        Test.stopTest();

        AsyncApexJob job = [
            SELECT Status, JobType
            FROM AsyncApexJob
            WHERE Id = :jobId
        ];

        System.assertEquals('Completed', job.Status);
        System.assertEquals('Queueable', job.JobType);
    }

    @IsTest
    static void testSchedulerExecution() {

        Test.startTest();

        String jobId = System.schedule(
            'InfluenceIQ Test Scheduler',
            '0 0 0 1 1 ? 2099',
            new InfluencerScoreScheduler()
        );

        Test.stopTest();

        CronTrigger scheduledJob = [
            SELECT Id, State, TimesTriggered
            FROM CronTrigger
            WHERE Id = :jobId
        ];

        System.assertNotEquals(
            null,
            scheduledJob.Id,
            'Scheduler job should be created successfully.'
        );
    }
}