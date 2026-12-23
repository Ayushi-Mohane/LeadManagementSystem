@isTest
public with sharing class LeadTriggerHandlerTest {
   
    // Test 1: Company is required
    @isTest
    static void testCompanyValidation() {

        Lead testLead = new Lead(
            LastName = 'Test',
            Status = 'Open - Not Contacted'
        );

        Database.SaveResult result = Database.insert(testLead, false);

        System.assertEquals(false, result.isSuccess());
        System.assert(
            result.getErrors()[0].getMessage().contains('Company is required')
        );
    }

    // Test 2: Invalid Email
    @isTest
    static void testEmailValidation() {

        Lead testLead = new Lead(
            LastName = 'Test',
            Company = 'ABC Company',
            Email = 'invalidemail',
            Status = 'Open - Not Contacted'
        );

        Database.SaveResult result = Database.insert(testLead, false);

        System.assertEquals(false, result.isSuccess());
        System.assert(
            result.getErrors()[0].getMessage().contains('valid email')
        );
    }

    // Test 3: Initial Follow-Up creation
    @isTest
    static void testInitialFollowUpCreation() {

        Lead testLead = new Lead(
            LastName = 'Test',
            Company = 'ABC Company',
            Status = 'Open - Not Contacted'
        );

        Test.startTest();
        insert testLead;
        Test.stopTest();

        List<Follow_Up__c> followUps = [
            SELECT Id, Lead__c, Status__c, Follow_Up_Date__c
            FROM Follow_Up__c
            WHERE Lead__c = :testLead.Id
        ];

        System.assertEquals(1, followUps.size());
        System.assertEquals('Planned', followUps[0].Status__c);
        System.assertEquals(
            System.today().addDays(2),
            followUps[0].Follow_Up_Date__c
        );
    }

    // Test 4: Task creation on Lead Status change
    @isTest
    static void testTaskCreationOnStatusChange() {

        Lead testLead = new Lead(
            LastName = 'Test',
            Company = 'ABC Company',
            Status = 'Open - Not Contacted'
        );

        insert testLead;

        Test.startTest();

        testLead.Status = 'Working - Contacted';
        update testLead;

        Test.stopTest();

        List<Task> tasks = [
            SELECT Id, Subject, WhoId, Status, Priority
            FROM Task
            WHERE WhoId = :testLead.Id
        ];

        System.assertEquals(1, tasks.size());
        System.assertEquals('Follow up with Lead', tasks[0].Subject);
        System.assertEquals('Not Started', tasks[0].Status);
        System.assertEquals('Normal', tasks[0].Priority);
    }
}

