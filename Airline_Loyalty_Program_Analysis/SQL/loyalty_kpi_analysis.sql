-- ============================================================================
-- AIRLINE LOYALTY PROGRAM: DATA CLEANING & KPI QUERIES
-- ============================================================================

-- 1. Create a Cleaned Customer View (Handling Nulls & Calculating Tenure)
CREATE OR REPLACE VIEW vw_cleaned_loyalty_members AS
SELECT 
    loyalty_number,
    country,
    province,
    city,
    gender,
    education,
    COALESCE(salary, (SELECT AVG(salary) FROM customer_loyalty_history)) AS cleaned_salary,
    marital_status,
    loyalty_card AS tier_status,
    clv AS customer_lifetime_value,
    enrollment_type,
    enrollment_year,
    enrollment_month,
    cancellation_year,
    CASE 
        WHEN cancellation_year IS NULL THEN 'Active'
        ELSE 'Churned'
    END AS member_status
FROM customer_loyalty_history;

-- 2. Monthly Flight Activity & Point Redemption Rate by Loyalty Tier
WITH monthly_activity AS (
    SELECT 
        c.tier_status,
        f.year,
        f.month,
        COUNT(DISTINCT f.loyalty_number) AS active_flyers,
        SUM(f.total_flights) AS total_flights,
        SUM(f.distance) AS total_distance_km,
        SUM(f.points_accumulated) AS points_earned,
        SUM(f.points_redeemed) AS points_redeemed
    FROM customer_flight_activity f
    JOIN vw_cleaned_loyalty_members c 
        ON f.loyalty_number = c.loyalty_number
    GROUP BY c.tier_status, f.year, f.month
)
SELECT 
    tier_status,
    year,
    month,
    active_flyers,
    total_flights,
    ROUND((points_redeemed / NULLIF(points_earned, 0)) * 100, 2) AS redemption_rate_pct,
    -- Month-over-Month Flight Growth using Window Function
    ROUND(
        (total_flights - LAG(total_flights) OVER (PARTITION BY tier_status ORDER BY year, month)) * 100.0 /
        NULLIF(LAG(total_flights) OVER (PARTITION BY tier_status ORDER BY year, month), 0), 
    2) AS mom_flight_growth_pct
FROM monthly_activity
ORDER BY tier_status, year, month;

-- 3. Top 10% High-Value Customers (CLV Ranking)
SELECT 
    loyalty_number,
    tier_status,
    city,
    customer_lifetime_value,
    NTILE(10) OVER (ORDER BY customer_lifetime_value DESC) AS clv_decile
FROM vw_cleaned_loyalty_members
WHERE member_status = 'Active';
