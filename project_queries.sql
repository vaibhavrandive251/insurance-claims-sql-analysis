-- =====================================================
-- Insurance Claims Data Analysis Queries
-- =====================================================


-- 1. Total Number of Policies
SELECT COUNT(*) AS total_policies
FROM insurance_data;


-- 2. Claim Status Distribution
SELECT claim_status, COUNT(*) AS total_claims
FROM insurance_data
GROUP BY claim_status;


-- 3. Region-wise Policy Count
SELECT region_code, COUNT(*) AS policy_count
FROM insurance_data
GROUP BY region_code;


-- 4. Average Vehicle Age
SELECT AVG(vehicle_age) AS avg_vehicle_age
FROM insurance_data;


-- 5. Safety Feature Impact (ESC)
SELECT is_esc, COUNT(*) AS count_records
FROM insurance_data
GROUP BY is_esc;


-- 6. Segment-wise Distribution
SELECT segment, COUNT(*) AS total_policies
FROM insurance_data
GROUP BY segment;


