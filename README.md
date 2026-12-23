# InfluenceIQ – Influencer Performance & Analytics Platform

## Project Overview

InfluenceIQ is a Salesforce-based influencer performance management and analytics platform designed to evaluate influencer performance and present insights through an interactive leaderboard.

The application uses Salesforce Apex for backend processing and Lightning Web Components (LWC) for displaying influencer performance data. Chart.js is integrated to provide visual analytics through interactive charts.

## Objectives

- Manage and evaluate influencer performance.
- Calculate influencer performance scores using Apex.
- Display influencer rankings through a centralized leaderboard.
- Provide filtering and search functionality.
- Visualize influencer analytics using charts.
- Automate scoring operations using Salesforce asynchronous Apex.

## Key Features

### 1. Influencer Leaderboard
- Displays influencer performance rankings.
- Retrieves records using an Apex controller.
- Supports searching and filtering.
- Provides a centralized view of influencer performance.

### 2. Influencer Scoring Engine
- Calculates influencer performance scores.
- Uses reusable Apex business logic.
- Supports automated score processing.

### 3. Interactive Analytics Dashboard
- Built using Lightning Web Components.
- Integrates Chart.js for graphical representation.
- Displays performance insights through charts.
- Supports platform and niche-based filtering.

### 4. Automated Processing
The project includes:
- Batch Apex
- Queueable Apex
- Scheduled Apex

These components support asynchronous and scheduled scoring operations.

## Technology Stack

| Technology | Purpose |
|---|---|
| Salesforce Platform | Application platform |
| Apex | Backend business logic |
| Lightning Web Components | User interface |
| Chart.js | Data visualization |
| SOQL | Salesforce data retrieval |
| Salesforce CLI | Development and deployment |
| Git & GitHub | Version control |

## Project Structure

```text
InfluenceIQ/
├── force-app/
│   └── main/default/
│       ├── classes/
│       │   ├── InfluencerLeaderboardController.cls
│       │   ├── InfluencerScoringService.cls
│       │   ├── InfluencerScoreBatch.cls
│       │   ├── InfluencerScoreQueueable.cls
│       │   ├── InfluencerScoreScheduler.cls
│       │   └── Test Classes
│       ├── lwc/
│       │   └── influencerLeaderboard/
│       │       ├── influencerLeaderboard.html
│       │       └── influencerLeaderboard.js
│       └── staticresources/
│           └── ChartJS.zip
├── config/
├── scripts/
├── package.json
├── sfdx-project.json
└── README.md
```

## Testing and Validation

The project includes Apex test classes to validate its backend functionality.

- InfluencerScoringServiceTest – 8 tests passed.
- InfluencerScoreBatchTest – 1 test passed.
- InfluencerLeaderboardControllerTest – 1 test passed.
- InfluencerScoreAutomationTest – 2 tests passed.

**Overall Test Results:**
- Total tests: 13
- Passed: 13
- Failed: 0
- Test success rate: 100%

The leaderboard was also manually validated using platform, niche, search, and clear-filter options. Both dashboard charts were verified.

## Development Environment

- Salesforce Developer Edition
- Salesforce CLI
- Visual Studio Code
- Salesforce Extension Pack
- GitHub

## Future Enhancements

- Integration with social media platforms.
- Real-time influencer engagement analytics.
- Advanced performance reporting.
- AI-powered influencer recommendations.
- Campaign performance tracking.

## Conclusion

InfluenceIQ demonstrates how Salesforce can be used to develop an influencer performance and analytics platform. By combining Apex automation, Lightning Web Components, and Chart.js, the project provides a centralized solution for influencer scoring, ranking, and performance visualization.

---

**Project Name:** InfluenceIQ  
**Platform:** Salesforce  
**Repository:** [GitHub – InfluenceIQ](https://github.com/ChethanReddyThummala/InfluenceIQ)

## Leaderboard LWC – Chart.js and Datatable

The InfluenceIQ Leaderboard Lightning Web Component provides:
- Influencer search by name.
- Platform and niche filters with a Clear Filters option.
- Interactive Chart.js bar charts comparing influence scores and followers.
- Salesforce lightning-datatable displaying influencer name, platform, niche, followers, engagement, and influence score.
- Automatic chart updates when filters or search criteria change.

The component retrieves leaderboard records through the Apex `InfluencerLeaderboardController` and loads Chart.js from the `ChartJS` static resource.

To deploy the component:
```bash
sf project deploy start --metadata LightningComponentBundle:influencerLeaderboard --target-org InfluenceIQ --wait 10

