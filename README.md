# 📊 Fintech Analytics Project

## Overview
This project demonstrates a **SQL-first business analytics system** built in **PostgreSQL** to support **data-driven decision-making** for a Groww-like fintech investment platform.  
All insights are generated using **recent data (last 6 months)** to reflect **real operational analytics**, not historical reporting.

The project focuses on **growth quality, activation efficiency, engagement depth, retention behavior, revenue performance, and marketing ROI**—the core analytics pillars for fintech businesses.

---

## Business Context
Fintech platforms operate with:
- High-volume user signups
- Regulatory onboarding (KYC)
- Multiple investment products
- Long-term customer value considerations

Leadership requires a **single source of truth** to answer questions such as:
- Are users becoming active investors?
- Which products and channels drive sustainable revenue?
- Where are users dropping off in the funnel?
- Is marketing spend generating sufficient returns?

This project addresses these needs using **clean data modeling, scalable SQL logic, and executive-ready KPIs**.

---

## Project Objectives
- Build a **SQL-first analytics framework** using PostgreSQL
- Track **signup → KYC → transaction** funnels
- Measure **user engagement (DAU / MAU / sessions)**
- Perform **cohort retention analysis**
- Analyze **revenue performance and unit economics**
- Evaluate **marketing ROI and CAC**
- Create **reusable SQL views** for dashboards and reporting

---

## Data Model
The project uses a relational schema designed to mirror a real fintech platform:

| Table | Description |
|------|------------|
| `users` | User demographics and acquisition details |
| `accounts` | KYC status and completion dates |
| `transactions` | Investment activity and platform revenue |
| `sessions` | App and web engagement events |
| `marketing_spend` | Channel-wise marketing costs |

All data is **synthetically generated but behaviorally realistic**, constrained to the **last 6 months**.

---

## Key Business Questions Answered
1. How many users are actively engaging with the platform?
2. What percentage of users complete KYC and transact?
3. Which acquisition channels generate the highest revenue per user?
4. Which investment products drive repeat usage and revenue?
5. How do recent user cohorts retain over time?
6. How engaged are users before their first transaction?
7. Is marketing spend justified by the revenue generated?
8. Which cities contribute the most to revenue?
9. Do higher-income users retain and transact more?
10. What percentage of users become repeat investors?

---

## Key KPIs
- Monthly Active Users (MAU – last 30 days)
- Activation Rate
- KYC Completion Rate
- Revenue (last 90 days)
- Revenue by Product
- Cohort Retention
- Sessions Before First Transaction
- Revenue per User (RPU)
- Customer Acquisition Cost (CAC)
- Repeat Investor Percentage

All KPIs are calculated **directly in SQL** and exposed via **views** for scalability.

---

## SQL-First Approach
This project intentionally prioritizes SQL because:
- Fintech analytics relies on **data warehouses**
- Business logic must be **transparent and auditable**
- Dashboards consume **SQL views**
- SQL enables **scalable, repeatable analysis**

Python or BI tools are optional and used only for visualization.

---

## Repository Structure
```text
fintech-analytics/
│
├── sql/
│   ├── 01_schema.sql
│   ├── 02_data_insertion.sql
│   ├── 03_kpis.sql
│   ├── 04_views.sql
│
├── documentation/
│   ├── business_questions.md
│   ├── kpi_definitions.md
│   └── case_study.md
│
├── dashboards/
│   └── dashboard_wireframe.png
│
└── README.md
