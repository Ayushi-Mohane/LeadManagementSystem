public with sharing class LeadTriggerHelper {

    private static Set<Id> processedLeadIds = new Set<Id>();

    // Validate Lead data
    public static void validateLeadData(List<Lead> newLeads) {
        for (Lead leadRecord : newLeads) {

            if (String.isBlank(leadRecord.Company)) {
                leadRecord.addError('Company is required for Lead.');
            }

            if (leadRecord.Email != null &&
                !leadRecord.Email.contains('@')) {
                leadRecord.addError('Please enter valid email address.');
            }
        }
    }

    // Create initial Follow-Up
    public static void createInitialFollowUp(List<Lead> newLeads) {

        List<Follow_Up__c> followUpsToInsert =
            new List<Follow_Up__c>();

        for (Lead leadRecord : newLeads) {

            if (!processedLeadIds.contains(leadRecord.Id)) {

                processedLeadIds.add(leadRecord.Id);

                Follow_Up__c followUp = new Follow_Up__c();
                followUp.Lead__c = leadRecord.Id;
                followUp.Follow_Up_Date__c =
                    System.today().addDays(2);
                followUp.Status__c = 'Planned';
                followUp.Notes__c =
                    'Initial follow-up created automatically.';

                followUpsToInsert.add(followUp);
            }
        }

        if (!followUpsToInsert.isEmpty()) {
            insert followUpsToInsert;
        }
    }

    // Create Task when Lead status changes
    public static void handleStatusChange(
        List<Lead> newLeads,
        Map<Id, Lead> oldLeadMap
    ) {

        List<Task> tasksToInsert = new List<Task>();

        for (Lead newLead : newLeads) {

            Lead oldLead = oldLeadMap.get(newLead.Id);

            if (newLead.Status != oldLead.Status &&
                newLead.Status == 'Working - Contacted') {

                Task taskRecord = new Task();
                taskRecord.Subject = 'Follow up with Lead';
                taskRecord.WhoId = newLead.Id;
                taskRecord.ActivityDate =
                    System.today().addDays(1);
                taskRecord.Status = 'Not Started';
                taskRecord.Priority = 'Normal';
                taskRecord.Description =
                    'Lead status changed to Working - Contacted.';

                tasksToInsert.add(taskRecord);
            }
        }

        if (!tasksToInsert.isEmpty()) {
            insert tasksToInsert;
        }
    }
}

