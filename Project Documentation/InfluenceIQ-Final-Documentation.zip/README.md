# InfluenceIQ – Influencer Performance & Analytics Platform

## 1. Project Overview

InfluenceIQ is a Salesforce-based influencer performance management and analytics platform. It evaluates influencer performance using a configurable weighted scoring engine and presents rankings through an interactive Lightning Web Component leaderboard.

## 2. Project Objectives

- Manage influencer profiles and performance data.
- Calculate weighted influencer scores.
- Display influencer rankings.
- Search and filter influencers.
- Visualize performance using Chart.js.
- Automate scoring using asynchronous Apex.

## 3. Key Features

### Influencer Management
- Store influencer profile and contact information.
- Track social media platform and niche.
- Maintain follower count, engagement, growth, audience fit and campaign ROI.

### Weighted Scoring Engine
- Calculates performance scores using Apex.
- Uses configurable Custom Metadata weights.
- Validates score ranges and scoring weights.
- Supports individual and bulk score updates.

### Interactive Leaderboard
- Search influencers by name.
- Filter by platform and niche.
- Clear all filters.
- Display results in a Salesforce Lightning datatable.

### Analytics Dashboard
- Chart.js integration through a Salesforce Static Resource.
- Influence score comparison chart.
- Followers comparison chart.
- Charts update when filters change.

### Automated Processing
- Batch Apex
- Queueable Apex
- Scheduled Apex
- Trigger-based scoring automation

## 4. Influencer Scoring Formula

InfluenceIQ calculates the final score using:

**Influence Score = (E × WE) + (G × WG) + (A × WA) + (R × WR)**

Where:

| Component | Description | Weight |
|---|---|---:|
| E | Engagement Score | 30% |
| G | Follower Growth Score | 20% |
| A | Audience Fit Score | 25% |
| R | Campaign ROI Score | 25% |
| | **Total** | **100%** |

### Example

Assume an influencer has:

- Engagement = 80
- Follower Growth = 70
- Audience Fit = 90
- Campaign ROI = 85

Calculation:

(80 × 0.30) + (70 × 0.20) + (90 × 0.25) + (85 × 0.25)

= 24 + 14 + 22.5 + 21.25

**Final Influence Score = 81.75**

### Scoring Configuration

Weights are stored in the Salesforce Custom Metadata Type:

`Influencer_Scoring_Weights__mdt`

The default record is `Default`.

| Metadata Field | Configured Value |
|---|---:|
| Engagement_Weight__c | 0.30 |
| Growth_Weight__c | 0.20 |
| Audience_Fit_Weight__c | 0.25 |
| ROI_Weight__c | 0.25 |

The scoring service validates that all weights are present, non-negative and total 1.00. Input scores must be between 0 and 100. The final result is rounded to two decimal places using HALF_UP rounding.

Weights can be changed through Custom Metadata without modifying the Apex formula, provided the total remains 1.00.

## 5. Data Model

### Custom Object: Influencer__c

Stores influencer profiles and performance information.

| Field API Name | Purpose |
|---|---|
| Name | Influencer name |
| email__c | Email address |
| Phone__c | Contact number |
| City__c | City |
| Country__c | Country |
| Platform__c | Social media platform |
| Nic__c | Influencer niche |
| Fo__c | Follower count |
| Engage__c | Engagement score |
| Follower_Growth_Score__c | Follower growth score |
| Audience__c | Audience fit score |
| Campaign_ROI__c | Campaign ROI score |
| Budget_Per_Post__c | Budget per post |
| Influence__c | Calculated influence score |

### Custom Metadata: Influencer_Scoring_Weights__mdt

Stores the configurable scoring weights.

| Field API Name | Purpose |
|---|---|
| Engagement_Weight__c | Engagement weight |
| Growth_Weight__c | Follower growth weight |
| Audience_Fit_Weight__c | Audience fit weight |
| ROI_Weight__c | Campaign ROI weight |

## 6. System Architecture

1. Influencer information is stored in the Salesforce custom object.
2. Scoring weights are retrieved from Custom Metadata.
3. Apex services calculate influencer scores.
4. Trigger and asynchronous Apex components support automated processing.
5. The Apex leaderboard controller retrieves influencer records.
6. The Lightning Web Component displays leaderboard information.
7. Chart.js renders performance comparison charts.

## 7. Technology Stack

| Technology | Purpose |
|---|---|
| Salesforce Developer Edition | Cloud application platform |
| Apex | Backend business logic |
| SOQL | Data retrieval |
| Custom Objects | Influencer data storage |
| Custom Metadata | Scoring configuration |
| Lightning Web Components | User interface |
| Chart.js | Data visualization |
| Salesforce CLI | Deployment |
| Git and GitHub | Version control |

## 8. Project Structure

```text
InfluenceIQ/
├── force-app/
│   └── main/default/
│       ├── applications/
│       │   └── InfluenceIQ.app-meta.xml
│       ├── classes/
│       │   ├── InfluencerLeaderboardController.cls
│       │   ├── InfluencerScoringService.cls
│       │   ├── InfluencerScoreBatch.cls
│       │   ├── InfluencerScoreQueueable.cls
│       │   ├── InfluencerScoreScheduler.cls
│       │   └── Test Classes
│       ├── triggers/
│       ├── lwc/
│       │   └── influencerLeaderboard/
│       ├── objects/
│       │   ├── influencer__c/
│       │   └── Influencer_Scoring_Weights__mdt/
│       └── staticresources/
│           └── ChartJS.zip
├── config/
├── scripts/
├── sfdx-project.json
├── package.json
└── README.md