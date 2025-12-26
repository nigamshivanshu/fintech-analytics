-- Inserting Records in Users table
INSERT INTO users (
    signup_date,
    city,
    age_group,
    income_bucket,
    acquisition_channel
)
SELECT
    CURRENT_DATE - (random() * 180)::INT,
    (ARRAY['Mumbai','Bangalore','Delhi','Pune','Hyderabad'])[floor(random()*5)+1],
    (ARRAY['18-25','26-35','36-45'])[floor(random()*3)+1],
    (ARRAY['Low','Medium','High'])[floor(random()*3)+1],
    CASE
        WHEN random() < 0.35 THEN 'Organic'
        WHEN random() < 0.60 THEN 'Google Ads'
        WHEN random() < 0.85 THEN 'Meta Ads'
        ELSE 'Referral'
    END
FROM generate_series(1,2500);


-- Inserting Records in Accounts table
INSERT INTO accounts (
    user_id,
    kyc_status,
    kyc_completed_date
)
SELECT
    user_id,
    CASE WHEN random() < 0.78 THEN 'Completed' ELSE 'Pending' END,
    signup_date + (random() * 5)::INT
FROM users;


-- Inserting Transactions
INSERT INTO transactions (
    user_id,
    transaction_date,
    product_type,
    amount,
    revenue,
    transaction_status
)
SELECT
    a.user_id,
    a.kyc_completed_date + (random() * 90)::INT,
    CASE
        WHEN random() < 0.40 THEN 'Stocks'
        WHEN random() < 0.70 THEN 'Mutual Funds'
        WHEN random() < 0.90 THEN 'SIP'
        ELSE 'ETF'
    END,

    -- transaction amount (₹500 – ₹3L, skewed)
    ROUND((EXP(random() * 7) + 500)::numeric, 2),

    -- platform revenue (brokerage)
    ROUND(
        (
            CASE
                WHEN random() < 0.20 THEN random() * 1800 + 600
                ELSE random() * 400 + 120
            END
        )::numeric,
        2
    ),

    'Success'
FROM accounts a
JOIN generate_series(1,6) g ON true
WHERE a.kyc_status = 'Completed'
  AND random() < 0.40;



-- Inserting Sessions
INSERT INTO sessions (
    user_id,
    session_date,
    device_type
)
SELECT
    u.user_id,
    CURRENT_DATE - (random() * 30)::INT,
    CASE
        WHEN random() < 0.70 THEN 'Android'
        WHEN random() < 0.90 THEN 'iOS'
        ELSE 'Web'
    END
FROM users u
JOIN generate_series(1,8) g ON true
WHERE random() < 0.65;


-- Inserting Marketing spend
INSERT INTO marketing_spend (
    date,
    channel,
    cost
)
SELECT
    CURRENT_DATE - s,
    c.channel,
    ROUND(
        (
            CASE
                WHEN c.channel = 'Google Ads' THEN random() * 18000 + 8000
                WHEN c.channel = 'Meta Ads'   THEN random() * 15000 + 7000
                WHEN c.channel = 'Referral'   THEN random() * 6000  + 2000
            END
        )::numeric,
        2
    )
FROM generate_series(0,90) s
CROSS JOIN (
    VALUES
        ('Google Ads'),
        ('Meta Ads'),
        ('Referral')
) c(channel);