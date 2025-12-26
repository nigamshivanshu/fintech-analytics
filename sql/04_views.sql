-------------------------views ------------------------------------------

CREATE VIEW v_mau_last_30_days AS
SELECT COUNT(DISTINCT user_id) AS mau
FROM sessions
WHERE session_date >= CURRENT_DATE - INTERVAL '30 days';


CREATE VIEW v_revenue_last_90_days AS
SELECT SUM(revenue) AS revenue
FROM transactions
WHERE transaction_date >= CURRENT_DATE - INTERVAL '90 days';

CREATE VIEW v_activation_rate AS
SELECT
    ROUND(
        COUNT(DISTINCT t.user_id)::numeric /
        COUNT(DISTINCT u.user_id) * 100, 2
    ) AS activation_rate
FROM users u
LEFT JOIN transactions t ON u.user_id=t.user_id;