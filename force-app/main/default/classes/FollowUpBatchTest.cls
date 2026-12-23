@isTest
private class FollowUpBatchTest {

    @isTest
    static void testMissedFollowUpBatch() {

        Lead testLead = new Lead(
            LastName = 'Test Lead',
            Company = 'ABC Company',
            Status = 'Open - Not Contacted'
        );
        insert testLead;

        List<Follow_Up__c> followUps = new List<Follow_Up__c>();

        // Overdue follow-up
        followUps.add(new Follow_Up__c(
            Lead__c = testLead.Id,
            Follow_Up_Date__c = Date.today().addDays(-2),
            Status__c = 'Planned'
        ));

        // Future follow-up
        followUps.add(new Follow_Up__c(
            Lead__c = testLead.Id,
            Follow_Up_Date__c = Date.today().addDays(2),
            Status__c = 'Planned'
        ));

        insert followUps;

        Test.startTest();
        Database.executeBatch(new FollowUpBatch(), 200);
        Test.stopTest();

        List<Follow_Up__c> updatedFollowUps = [
            SELECT Id, Status__c, Follow_Up_Date__c
            FROM Follow_Up__c
            WHERE Id IN :followUps
        ];

        System.assertEquals(
            'Missed',
            updatedFollowUps[0].Status__c,
            'Overdue follow-up should be marked as Missed.'
        );

        System.assertEquals(
            'Planned',
            updatedFollowUps[1].Status__c,
            'Future follow-up should remain Planned.'
        );
    }
}
