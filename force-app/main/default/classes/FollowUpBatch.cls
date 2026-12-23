public with sharing class FollowUpBatch implements Database.Batchable<SObject> {

    public Database.QueryLocator start(Database.BatchableContext bc) {

        Date todayDate = Date.today();

        return Database.getQueryLocator([
            SELECT Id, Status__c, Follow_Up_Date__c
            FROM Follow_Up__c
            WHERE Status__c = 'Planned'
            AND Follow_Up_Date__c < :todayDate
        ]);
    }

    public void execute(
        Database.BatchableContext bc,
        List<SObject> scope
    ) {
        for (SObject record : scope) {
            Follow_Up__c followUp = (Follow_Up__c) record;
            followUp.Status__c = 'Missed';
        }

        update scope;
    }

    public void finish(Database.BatchableContext bc) {
        System.debug('Follow-Up Batch processing completed.');
    }
}
