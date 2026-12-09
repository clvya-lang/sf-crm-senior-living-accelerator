# Senior Living CRM Accelerator

[![Deploy to Salesforce](https://raw.githubusercontent.com/afawcett/githubsfdeploy/master/src/main/webapp/resources/img/deploy.png)](https://githubsfdeploy.herokuapp.com?owner=clvya-lang&repo=sf-crm-senior-living-accelerator)

Full-stack Salesforce DX CRM accelerator for multi-community senior living operators. Unifies B2C family move-in pipelines, B2B/paid referral sources, real-time unit inventory and occupancy, waitlist priority, resident clinical assessments, EMR sync readiness, and marketing event attribution.

## Data Model
```mermaid
erDiagram
    Senior_Community ||--o{ Community_Unit : "Units"
    Senior_Community ||--o{ Prospect_Inquiry : "Inquiries"
    Senior_Community ||--o{ Community_Event : "Events"
    Community_Unit ||--o{ Prospect_Inquiry : "Assigned Unit"
    Referral_Source ||--o{ Prospect_Inquiry : "Referrals"
    Prospect_Inquiry ||--o{ Resident_Assessment : "Assessments"
```
