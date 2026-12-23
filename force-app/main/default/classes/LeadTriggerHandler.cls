public with sharing class LeadTriggerHandler {

    public static void beforeInsert(List<Lead> newLeads) {
        LeadTriggerHelper.validateLeadData(newLeads);
    }

    public static void beforeUpdate(List<Lead> newLeads) {
        LeadTriggerHelper.validateLeadData(newLeads);
    }

    public static void afterInsert(List<Lead> newLeads) {
        LeadTriggerHelper.createInitialFollowUp(newLeads);
    }

    public static void afterUpdate(List<Lead> newLeads, Map<Id, Lead> oldLeadMap) {
        LeadTriggerHelper.handleStatusChange(newLeads, oldLeadMap);
    }
}