-- =====================================================
-- Insurance Claims SQL Analysis Project
-- Author: Vaibhav Randive
-- Tool Used: MySQL Workbench
-- Description: Importing and Structuring Insurance Dataset
-- =====================================================


-- Step 1: Create Database
CREATE DATABASE insurance_project;

-- Step 2: Use Database
USE insurance_project;


-- Step 3: Create Table Structure (41 Columns)
CREATE TABLE insurance_data (

    -- Policy Information
    policy_id VARCHAR(50),
    subscription_length INT,
    vehicle_age INT,
    customer_age INT,
    
    -- Regional Information
    region_code VARCHAR(50),
    region_density INT,
    
    -- Vehicle Details
    segment VARCHAR(50),
    model VARCHAR(100),
    fuel_type VARCHAR(50),
    max_torque VARCHAR(50),
    max_power VARCHAR(50),
    engine_type VARCHAR(50),
    airbags INT,
    
    -- Safety Features
    is_esc VARCHAR(10),
    is_adjustable_steering VARCHAR(10),
    is_tpms VARCHAR(10),
    is_parking_sensors VARCHAR(10),
    is_parking_camera VARCHAR(10),
    
    -- Technical Specifications
    rear_brakes_type VARCHAR(50),
    displacement INT,
    cylinder INT,
    transmission_type VARCHAR(50),
    steering_type VARCHAR(50),
    turning_radius FLOAT,
    length INT,
    width INT,
    gross_weight INT,
    
    -- Additional Features
    is_front_fog_lights VARCHAR(10),
    is_rear_window_wiper VARCHAR(10),
    is_rear_window_washer VARCHAR(10),
    is_rear_window_defogger VARCHAR(10),
    is_brake_assist VARCHAR(10),
    is_power_door_locks VARCHAR(10),
    is_central_locking VARCHAR(10),
    is_power_steering VARCHAR(10),
    is_driver_seat_height_adjustable VARCHAR(10),
    is_day_night_rear_view_mirror VARCHAR(10),
    is_ecw VARCHAR(10),
    is_speed_alert VARCHAR(10),
    
    -- Rating & Claim Status
    ncap_rating VARCHAR(10),
    claim_status VARCHAR(20)
);


-- Step 4: Load CSV Data into Table
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/insurance_claim.csv'
INTO TABLE insurance_data
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;



