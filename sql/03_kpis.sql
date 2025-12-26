-- CORE BUSINESS KPIs

-- KPI 1 — Monthly Active Users (MAU)

SELECT
    COUNT(DISTINCT user_id) AS mau_last_30_days
FROM sessions
WHERE session_date >= CURRENT_DATE - INTERVAL '30 days';

-- KPI 2 — Signup → KYC → Transaction Funnel

SELECT
    COUNT(DISTINCT u.user_id) AS signed_up,
    COUNT(DISTINCT a.user_id) FILTER (WHERE a.kyc_status='Completed') AS kyc_completed,
    COUNT(DISTINCT t.user_id) AS transacted_users
FROM users u
LEFT JOIN accounts a ON u.user_id=a.user_id
LEFT JOIN transactions t ON u.user_id=t.user_id;

-- KPI 3 — Activation Rate (Recent Users)

SELECT
    ROUND(
        COUNT(DISTINCT t.user_id)::numeric /
        COUNT(DISTINCT u.user_id) * 100, 2
    ) AS activation_rate_pct
FROM users u
LEFT JOIN transactions t ON u.user_id=t.user_id
WHERE u.signup_date >= CURRENT_DATE - INTERVAL '180 days';

-- KPI 4 — Revenue (Last 90 Days)

SELECT
    SUM(revenue) AS revenue_last_90_days
FROM transactions
WHERE transaction_date >= CURRENT_DATE - INTERVAL '90 days';

-- KPI 5 — Revenue by Product

SELECT
    product_type,
    SUM(revenue) AS total_revenue
FROM transactions
GROUP BY product_type
ORDER BY total_revenue DESC;

-- KPI 6 — Cohort Retention (Monthly)

SELECT
    DATE_TRUNC('month', u.signup_date) AS cohort_month,
    DATE_TRUNC('month', t.transaction_date) AS active_month,
    COUNT(DISTINCT t.user_id) AS active_users
FROM users u
JOIN transactions t ON u.user_id=t.user_id
WHERE u.signup_date >= CURRENT_DATE - INTERVAL '180 days'
GROUP BY 1,2
ORDER BY 1,2;

-- KPI 7 — Sessions Before First Transaction

SELECT
    AVG(session_count) AS avg_sessions_before_txn
FROM (
    SELECT
        s.user_id,
        COUNT(*) AS session_count
    FROM sessions s
    JOIN transactions t ON s.user_id=t.user_id
    WHERE s.session_date < t.transaction_date
    GROUP BY s.user_id
) sub;

-- KPI 8 — Revenue per User by Channel

SELECT
    u.acquisition_channel,
    SUM(t.revenue) / COUNT(DISTINCT u.user_id) AS revenue_per_user
FROM users u
JOIN transactions t ON u.user_id=t.user_id
GROUP BY 1
ORDER BY 2 DESC;

-- KPI 9 — CAC vs Revenue (Investor Metric)
WITH spend AS (
    SELECT
        channel,
        SUM(cost) AS total_cost
    FROM marketing_spend
    WHERE date >= CURRENT_DATE - INTERVAL '90 days'
      AND channel != 'Organic'   -- IMPORTANT
    GROUP BY channel
),
recent_users AS (
    SELECT
        acquisition_channel AS channel,
        COUNT(DISTINCT user_id) AS users_acquired
    FROM users
    WHERE signup_date >= CURRENT_DATE - INTERVAL '90 days'
    GROUP BY acquisition_channel
),
paying_users AS (
    SELECT
        u.acquisition_channel AS channel,
        COUNT(DISTINCT t.user_id) AS paying_users
    FROM users u
    JOIN transactions t ON u.user_id = t.user_id
    WHERE u.signup_date >= CURRENT_DATE - INTERVAL '90 days'
    GROUP BY u.acquisition_channel
),
recent_revenue AS (
    SELECT
        u.acquisition_channel AS channel,
        SUM(t.revenue) AS total_revenue
    FROM users u
    JOIN transactions t ON u.user_id = t.user_id
    WHERE u.signup_date >= CURRENT_DATE - INTERVAL '90 days'
    GROUP BY u.acquisition_channel
)
SELECT
    u.channel,
    CASE
        WHEN u.channel = 'Organic' THEN 0
        ELSE ROUND(s.total_cost / NULLIF(u.users_acquired,0),2)
    END AS cac,
    ROUND(r.total_revenue / NULLIF(u.users_acquired,0),2) AS arpu,
    ROUND(r.total_revenue / NULLIF(p.paying_users,0),2) AS arppu
FROM recent_users u
LEFT JOIN spend s ON u.channel = s.channel
LEFT JOIN recent_revenue r ON u.channel = r.channel
LEFT JOIN paying_users p ON u.channel = p.channel;


-- KPI 10 Repeat Investors %

SELECT
    ROUND(
        COUNT(DISTINCT user_id) FILTER (WHERE txn_count > 1)::numeric /
        COUNT(DISTINCT user_id) * 100, 2
    ) AS repeat_investor_pct
FROM (
    SELECT user_id, COUNT(*) AS txn_count
    FROM transactions
    GROUP BY user_id
) t;
