\# Case Study – SQL-First Fintech Analytics (Groww-Style)



\## Background

Fintech platforms like Groww operate in a highly competitive environment where:

\- User acquisition costs are high

\- Regulatory compliance (KYC) impacts conversion

\- Long-term retention determines profitability



Leadership requires \*\*accurate, recent, and actionable insights\*\* to guide decisions across growth, product, and marketing teams.



---



\## Problem Statement

The business lacked a \*\*single, reliable analytics system\*\* to answer critical questions such as:

\- Are new users converting into active investors?

\- Which products and channels drive sustainable revenue?

\- Where are users dropping off in the funnel?

\- Are recent user cohorts retaining effectively?



Decisions were at risk of being driven by \*\*vanity metrics\*\* instead of real engagement and revenue signals.



---



\## Objective

To build a \*\*SQL-first analytics framework\*\* that:

\- Uses only \*\*recent (last 6 months) data\*\*

\- Tracks user growth, activation, engagement, retention, and revenue

\- Supports leadership reviews and data-driven decision-making

\- Scales easily through reusable SQL views



---



\## Approach



\### 1. Data Modeling

Designed a relational schema representing:

\- Users and acquisition channels

\- KYC status and regulatory funnel

\- Transaction behavior and revenue

\- Engagement through session data

\- Marketing spend for ROI analysis



\### 2. Data Generation

Simulated realistic fintech behavior:

\- ~2,500 recent users

\- ~45% transaction activation

\- ~78% KYC completion

\- High-frequency session activity

\- Daily marketing spend across channels



All data was constrained to \*\*rolling recent windows\*\* to reflect real operational analytics.



---



\## Analysis Performed

Using PostgreSQL and advanced SQL:

\- Built signup → KYC → transaction funnels

\- Calculated MAU and engagement metrics

\- Performed cohort retention analysis

\- Analyzed revenue by product and city

\- Evaluated CAC vs revenue by acquisition channel

\- Measured repeat investor behavior



All logic was implemented directly in SQL for transparency and scalability.



---



\## Key Insights (Sample)

\- Users who completed KYC within 3 days showed significantly higher activation.

\- SIP and Mutual Fund products demonstrated stronger repeat usage compared to one-time stock trades.

\- Organic and Referral channels delivered higher revenue per user despite lower acquisition volume.

\- Users with higher pre-transaction engagement converted at higher rates.

\- Certain recent cohorts showed stronger retention, indicating improved onboarding effectiveness.



---



\## Business Impact

The analytics system enables leadership to:

\- Focus marketing spend on high-value channels

\- Improve onboarding and KYC flows

\- Prioritize high-retention products

\- Track growth quality, not just growth volume

\- Support executive and investor reporting with confidence



---



\## Conclusion

This project demonstrates how a \*\*SQL-first, business-driven analytics approach\*\* can power meaningful decision-making in a fintech environment.  

By focusing on \*\*recent data, clean metrics, and executive relevance\*\*, the system closely mirrors real-world analytics workflows at Groww.



---





