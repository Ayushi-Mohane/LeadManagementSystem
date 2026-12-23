
import { LightningElement, wire, track } from 'lwc';

import getLeads from '@salesforce/apex/LeadController.getLeads';
import getLeadDetails from '@salesforce/apex/LeadController.getLeadDetails';
import updateLeadStatus from '@salesforce/apex/LeadController.updateLeadStatus';
import createFollowUp from '@salesforce/apex/FollowUpController.createFollowUp';

import { refreshApex } from '@salesforce/apex';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class LeadManagement extends LightningElement {

    @track leads = [];
    @track selectedLead;
    @track selectedStatus;
    @track followUpDate;
    @track followUpNotes;

    wiredLeadResult;

    columns = [
        { label: 'Name', fieldName: 'Name' },
        { label: 'Company', fieldName: 'Company' },
        { label: 'Email', fieldName: 'Email' },
        { label: 'Status', fieldName: 'Status' },
        {
            type: 'button',
            typeAttributes: {
                label: 'View',
                name: 'view',
                variant: 'brand'
            }
        }
    ];

    statusOptions = [
        { label: 'Open - Not Contacted', value: 'Open - Not Contacted' },
        { label: 'Working - Contacted', value: 'Working - Contacted' },
        { label: 'Closed - Converted', value: 'Closed - Converted' },
        { label: 'Closed - Not Converted', value: 'Closed - Not Converted' }
    ];

    @wire(getLeads)
    wiredLeads(result) {
        this.wiredLeadResult = result;

        if (result.data) {
            this.leads = result.data;
        } else if (result.error) {
            this.showToast('Error', 'Unable to load leads', 'error');
        }
    }

    handleRowAction(event) {
        const actionName = event.detail.action.name;
        const row = event.detail.row;

        if (actionName === 'view') {
            this.loadLeadDetails(row.Id);
        }
    }

    loadLeadDetails(leadId) {
        getLeadDetails({ leadId: leadId })
            .then(result => {
                this.selectedLead = result;
                this.selectedStatus = result.Status;
            })
            .catch(error => {
                this.showToast('Error', 'Unable to load lead details', 'error');
            });
    }

    handleStatusChange(event) {
        this.selectedStatus = event.detail.value;
    }

    updateStatus() {
        if (!this.selectedLead) {
            this.showToast('Error', 'Please select a lead first', 'error');
            return;
        }

        updateLeadStatus({
            leadId: this.selectedLead.Id,
            statusValue: this.selectedStatus
        })
            .then(() => {
                this.showToast('Success', 'Lead status updated successfully', 'success');
                return refreshApex(this.wiredLeadResult);
            })
            .catch(error => {
                this.showToast('Error', 'Unable to update lead status', 'error');
            });
    }

    handleFollowUpDateChange(event) {
        this.followUpDate = event.target.value;
    }

    handleNotesChange(event) {
        this.followUpNotes = event.target.value;
    }

    createFollowUpRecord() {
        if (!this.selectedLead) {
            this.showToast('Error', 'Please select a lead first', 'error');
            return;
        }

        createFollowUp({
            leadId: this.selectedLead.Id,
            followUpDate: this.followUpDate,
            notes: this.followUpNotes
        })
            .then(() => {
                this.showToast('Success', 'Follow-up created successfully', 'success');
                this.followUpDate = null;
                this.followUpNotes = null;
            })
            .catch(error => {
                this.showToast('Error', 'Unable to create follow-up', 'error');
            });
    }

    handleRefresh() {
        refreshApex(this.wiredLeadResult);
    }

    showToast(title, message, variant) {
        const event = new ShowToastEvent({
            title: title,
            message: message,
            variant: variant
        });

        this.dispatchEvent(event);
    }
}
