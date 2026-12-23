public with sharing class LeadController {
   @AuraEnabled(cacheable=true)
public static List<Lead> getLeads() {
    return [
        SELECT Id, Name, Company, Email, Phone, Status, LeadSource, Owner.Name, CreatedDate
        FROM Lead
        ORDER BY CreatedDate DESC
        LIMIT 50
    ];
}

@AuraEnabled(cacheable=true)
public static Lead getLeadDetails(Id leadId) {
    return [
        SELECT Id, Name, FirstName, LastName, Company, Email, Phone, Status, LeadSource, Rating, Owner.Name
        FROM Lead
        WHERE Id = :leadId
        LIMIT 1
    ];
}

@AuraEnabled
public static Id createLead(String firstName, String lastName, String company, String email, String phone, String source) {
    try {
        Lead newLead = new Lead();
        newLead.FirstName = firstName;
        newLead.LastName = lastName;
        newLead.Company = company;
        newLead.Email = email;
        newLead.Phone = phone;
        newLead.LeadSource = source;
        newLead.Status = 'Open - Not Contacted';

        insert newLead;
        return newLead.Id;
    } catch (Exception ex) {
        ErrorLogger.logError('LeadController', 'createLead', ex.getMessage(), null);
        throw new AuraHandledException('Unable to create Lead. Please contact admin.');
    }
}

@AuraEnabled
public static void updateLeadStatus(Id leadId, String statusValue) {
    try {
        Lead leadRecord = new Lead(
            Id = leadId,
            Status = statusValue
        );

        update leadRecord;
    } catch (Exception ex) {
        ErrorLogger.logError('LeadController', 'updateLeadStatus', ex.getMessage(), String.valueOf(leadId));
        throw new AuraHandledException('Unable to update Lead status.');
    }
}

@AuraEnabled
public static void assignLead(Id leadId, Id userId) {
    try {
        Lead leadRecord = new Lead(
            Id = leadId,
            OwnerId = userId
        );

        update leadRecord;

        Lead_Assignment__c assignment = new Lead_Assignment__c();
        assignment.Lead__c = leadId;
        assignment.Assigned_User__c = userId;
        assignment.Assigned_Date__c = System.now();
        assignment.Status__c = 'Assigned';

        insert assignment;
    } catch (Exception ex) {
        ErrorLogger.logError('LeadController', 'assignLead', ex.getMessage(), String.valueOf(leadId));
        throw new AuraHandledException('Unable to assign Lead.');
    }
}

}