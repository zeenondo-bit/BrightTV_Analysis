# BrightTV Viewership Analysis

Analysis of BrightTV user profiles and viewing transactions to identify what drives consumption and where the biggest growth opportunities lie for the Customer Value Management (CVM) team.

## Overview
- **Objective:** BrightTV's CEO wants to grow the subscription base this financial year. This project answers four business questions:
  1. What are the user and usage trends on BrightTV?
  2. What factors influence consumption?
  3. What content should be scheduled on low-consumption days?
  4. What initiatives would grow the user base?
- **Role:** Data Analyst (end-to-end: planning, cleaning, analysis, dashboards, presentation)

## Data
- **Source:** Two datasets: user profiles and viewership transactions
- **Scope:** 5,375 user profiles and 10,000 viewing sessions, 1 Jan to 31 Mar 2016, 1,523 hours of viewing across 21 channels
- **Location:** Databricks (`june_intake.bright_tv_casestudy`); combined output table `workspace.casestudy_1.brighttv_summary`

## Tools
| Stage | Tool |
|---|---|
| Planning | Miro (process flow), Canva (project timeline) |
| Data cleaning & joins | Databricks SQL |
| Analysis | Excel (pivot tables, exploratory analysis) |
| Visualisation & dashboards | Excel, Power BI, Looker Studio (Data Studio), Lovable |
| Presentation | PowerPoint |
| Version control | GitHub |

## Approach
1. **Plan:** Map the analysis workflow in Miro and set milestones in a Canva timeline
2. **Clean:** Convert timestamps from UTC to SAST (+2), consolidate duplicate channel spellings, exclude invalid ages (920 profiles aged 0) from age analysis, and keep missing demographics as "Unknown" to preserve session volume
3. **Enrich and join:** Add session duration in minutes and seconds, screen-time buckets, hour of day, age groups and region; join viewership to profiles on UserID (97.4% of sessions matched)
4. **Analyse:** Sessions, watch hours, average session length and sessions per user by day, hour, channel, province, age and gender
5. **Visualise and present:** Build dashboards in Excel, Power BI, Looker Studio and Lovable, plus a final stakeholder presentation

## Key Insights
- **Consumption is event-led, not habit-led:** sport is 41% of sessions but 54% of watch hours, and all five peak days were live cricket fixtures.
- **Engagement is shallow:** the median session is 1.8 minutes, and 51% of viewers watched only once in three months.
- **A small core carries the platform:** the top 10% of viewers generate 58.6% of watch hours, and 989 profiles (18%) never streamed at all.
- **Monday is the weak point:** 115 hours against Saturday's 296, roughly 40% lower. Daily viewing peaks between 12:00 and 18:00.
- **The audience is narrow:** male viewers outnumber female 9:1, the 25–34 age band dominates, and Gauteng alone is 36% of watch hours.
- **The customer database is unreliable:** 3,765 duplicate emails and about 13% missing demographics limit CVM targeting.

## Recommendations
**Content for low days (Monday and Tuesday)**
- Sport highlights and magazine shows on Monday evenings to extend the weekend peak
- Anchor Monday prime time (17:00–20:00) with Channel O, Trace TV and Africa Magic, which already over-index on Mondays
- Late-afternoon kids' blocks to capture household viewing

**Growing the user base**
- Reactivate the 989 dormant profiles and the 51% single-session group, timed to a live fixture
- Fix the contact database: de-duplicate and capture demographics at sign-up, since this limits all targeting
- Turn events into habits with follow-up recommendations after live sport
- Widen the audience beyond young males in Gauteng; female and 45+ viewers are under-served
- Reduce early drop-off with faster load times and better content discovery

## Repository Structure
```
BrightTV_Analysis/
├── README.md
├── 1.Project Description & Raw Data/   # Case study brief and raw dataset
├── 2.Project Planning/                 # Miro process flow, Canva project timeline
├── 3.Data Processing/                  # Databricks SQL code + Excel output
└── 4.Project Presentation/             # Final presentation + Excel, Power BI, Looker Studio and Lovable dashboards
```

## Author
**Zanele Nondo**, CIMA-qualified Senior Financial Analyst (FP&A) and Data Analyst
