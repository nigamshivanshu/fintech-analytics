\# KPI Definitions – Fintech Analytics Project



\## Purpose

This document defines all key performance indicators (KPIs) used in the project to ensure:

\- Metric clarity

\- Consistency across dashboards

\- Alignment with leadership expectations



---



\## 1. Monthly Active Users (MAU)

\*\*Definition:\*\*  

Number of distinct users with at least one session in the last 30 days.



\*\*Business Use:\*\*  

Measures actual platform engagement.



---



\## 2. Activation Rate

\*\*Definition:\*\*  

Percentage of signed-up users who have completed at least one successful transaction.



\*\*Formula:\*\*  

Activated Users / Total Signed-Up Users × 100



\*\*Business Use:\*\*  

Evaluates onboarding and KYC effectiveness.



---



\## 3. KYC Completion Rate

\*\*Definition:\*\*  

Percentage of users who completed KYC after signup.



\*\*Business Use:\*\*  

Identifies regulatory funnel drop-offs.



---



\## 4. Revenue (Last 90 Days)

\*\*Definition:\*\*  

Total platform revenue generated from transactions in the last 90 days.



\*\*Business Use:\*\*  

Tracks short-term financial performance.



---



\## 5. Revenue by Product

\*\*Definition:\*\*  

Total revenue grouped by investment product type.



\*\*Business Use:\*\*  

Supports product prioritization and roadmap decisions.



---



\## 6. Cohort Retention

\*\*Definition:\*\*  

Number of users from the same signup month who transact in subsequent months.



\*\*Business Use:\*\*  

Measures long-term user engagement and retention quality.



---



\## 7. Sessions Before First Transaction

\*\*Definition:\*\*  

Average number of sessions a user has before completing their first transaction.



\*\*Business Use:\*\*  

Identifies friction in the conversion journey.



---



\## 8. Revenue per User (RPU)

\*\*Definition:\*\*  

Average revenue generated per user, segmented by acquisition channel.



\*\*Business Use:\*\*  

Helps evaluate acquisition quality.



---



\## 9. Customer Acquisition Cost (CAC)

\*\*Definition:\*\*  

Total marketing spend divided by number of users acquired via that channel.



\*\*Business Use:\*\*  

Measures marketing efficiency.



---



\## 10. Repeat Investor Percentage

\*\*Definition:\*\*  

Percentage of users who have completed more than one transaction.



\*\*Business Use:\*\*  

Indicates long-term platform value and loyalty.



---



\## Notes

\- All KPIs are calculated using \*\*rolling time windows\*\*

\- Metrics are computed directly in \*\*PostgreSQL using SQL\*\*

\- KPIs are exposed via \*\*SQL views\*\* for dashboards



