-- Create database
CREATE DATABASE fintech_analytics;


-- Create analytics schema
CREATE SCHEMA analytics;

-- Set default schema
SET search_path TO analytics;

-- Users Table
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    signup_date DATE NOT NULL,
    city TEXT,
    age_group TEXT,
    income_bucket TEXT,
    acquisition_channel TEXT
);

-- Accounts Table
CREATE TABLE accounts (
    account_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    kyc_status TEXT,
    kyc_completed_date DATE
);

-- Transactions Table
CREATE TABLE transactions (
    transaction_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    transaction_date DATE,
    product_type TEXT,
    amount NUMERIC(12,2),
    revenue NUMERIC(10,2),
    transaction_status TEXT
);

-- Sessions Table
CREATE TABLE sessions (
    session_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    session_date DATE,
    device_type TEXT
);

-- Marketing Spend Table
CREATE TABLE marketing_spend (
    date DATE,
    channel TEXT,
    cost NUMERIC(10,2)
);