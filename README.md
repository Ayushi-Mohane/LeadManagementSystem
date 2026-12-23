# Salesforce Lead Management System

## Project Overview

The Salesforce Lead Management System is a CRM application developed to manage leads and follow-up activities efficiently.

It helps sales representatives create and manage leads, track lead status, assign leads, and maintain follow-up records. The system uses Apex, Lightning Web Components (LWC), and Salesforce automation to reduce manual work and improve the lead management process.

## Technologies Used

- **Salesforce Platform** – CRM development
- **Apex** – Server-side business logic
- **SOQL** – Querying Salesforce records
- **Lightning Web Components (LWC)** – User interface development
- **JavaScript, HTML, CSS** – Frontend development
- **Salesforce Flows** – Process automation
- **Batch Apex** – Processing overdue follow-up records
- **Apex Scheduler** – Scheduling automated batch execution
- **VS Code** – Development environment
- **Salesforce CLI** – Deployment and development
- **Git & GitHub** – Version control and source code management

## Key Features

- Create, view, and update Lead records.
- Search and manage leads through a Lightning Web Component.
- Validate lead information before saving records.
- Automatically create an initial follow-up when a new lead is created.
- Automatically create a Task when a lead status changes to Working - Contacted.
- Assign leads to sales representatives using Salesforce Flow.
- Create and track follow-up activities.
- Automatically mark overdue planned follow-ups as Missed using Batch Apex.
- Schedule daily batch execution using Apex Scheduler.
- Log application errors using a custom Error Log object.
- Generate reports and dashboards to monitor lead and follow-up activities.
- Configure role hierarchy, profiles, permission sets, and sharing settings for access control.

## Apex Development

The project uses Apex classes and triggers to implement business logic and automate lead management processes.

- **LeadController** – Handles Lead-related operations such as retrieving lead records, viewing lead details, creating leads, updating lead status, and assigning leads.
- **FollowUpController** – Handles follow-up-related operations.
- **LeadTrigger** – Executes automation during Lead insertion and update.
- **LeadTriggerHandler** – Manages trigger execution logic.
- **LeadTriggerHelper** – Contains reusable methods for lead validation, automatic follow-up creation, and Task creation.
- **FollowUpBatch** – Identifies overdue planned follow-ups and updates their status to Missed.
- **FollowUpScheduler** – Schedules the batch process for daily execution.
- **ErrorLogger** – Handles application error logging.
- **Apex Test Classes** – Validate trigger and batch functionality.

## Lightning Web Component (LWC)

The project includes a custom Lightning Web Component named `leadManagement` that provides an interactive interface for managing leads.

### Features

- Display a list of Lead records.
- View individual Lead details.
- Search and filter leads.
- Create new Lead records.
- Update Lead status.
- Create follow-up records.
- Refresh the Lead list to display updated records.

The LWC communicates with Apex controllers to retrieve and manage Salesforce data.

## Salesforce Automation

The project uses Salesforce automation to reduce manual work and improve the lead follow-up process.

- **Auto Lead Assignment Flow:** Automatically assigns leads to sales representatives.
- **Follow-Up Reminder Flow:** Supports automated reminders for scheduled follow-up activities.
- **FollowUpBatch:** Identifies overdue planned follow-ups and marks them as Missed.
- **FollowUpScheduler:** Schedules the batch Apex process to run daily.

## Reports and Dashboard

Created Salesforce reports to monitor lead and follow-up activities:

- Leads by Status
- Leads by Owner
- Follow-Ups Due Today
- Missed Follow-Ups

Created a dashboard with the following components:
- Leads by Status (Donut Chart)
- Leads by Owner (Bar Chart)
- Follow-Ups Due Today (Table)
- Missed Follow-Ups (Table)

## Project Structure

```text
LeadManagementSystem/
│
├── force-app/
│   └── main/
│       └── default/
│           ├── classes/
│           ├── lwc/
│           │   └── leadManagement/
│           └── triggers/
│
├── .gitignore
├── sfdx-project.json
└── README.md
```