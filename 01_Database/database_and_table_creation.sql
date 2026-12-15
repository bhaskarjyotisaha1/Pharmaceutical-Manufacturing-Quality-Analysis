-- Create database for pharmaceutical manufacturing and quality analysis
CREATE DATABASE Pharma_Manufacturing_Quality_Analysis;

-- Select database
USE Pharma_Manufacturing_Quality_Analysis;

-- Creation of tables
USE Pharma_Manufacturing_Quality_Analysis;

-- 1. Product Master
CREATE TABLE product_master (
    product_id VARCHAR(20) PRIMARY KEY,
    product_name VARCHAR(100),
    dosage_form VARCHAR(50),
    strength VARCHAR(50),
    packaging_type VARCHAR(100),
    standard_batch_size INT
);


-- 2. Batch Details
CREATE TABLE batch_details (
    batch_id VARCHAR(20) PRIMARY KEY,
    product_id VARCHAR(20) NOT NULL,
    batch_date DATE,
    planned_quantity INT,
    batch_start TIME,
    batch_end TIME,
    batch_status VARCHAR(30),
    actual_filled_quantity INT,
    good_quantity INT,

    CONSTRAINT fk_batch_product
    FOREIGN KEY (product_id)
    REFERENCES product_master(product_id)
);


-- 3. Rejection Log
CREATE TABLE rejection_log (
    rejection_id VARCHAR(20) PRIMARY KEY,
    batch_id VARCHAR(20) NOT NULL,
    equipment_stage VARCHAR(100),
    defect_category VARCHAR(100),
    rejected_quantity INT,
    inspection_disposition VARCHAR(100),

    CONSTRAINT fk_rejection_batch
    FOREIGN KEY (batch_id)
    REFERENCES batch_details(batch_id)
);



-- 4. Quality Inspection
CREATE TABLE quality_inspection (
    inspection_id VARCHAR(20) PRIMARY KEY,
    batch_id VARCHAR(20) NOT NULL,
    inspection_stage VARCHAR(100),
    inspection_date DATE,
    sample_size INT,
    defects_found INT,
    inspection_result VARCHAR(50),
    inspected_by VARCHAR(100),

    CONSTRAINT fk_inspection_batch
    FOREIGN KEY (batch_id)
    REFERENCES batch_details(batch_id)
);

-- Display all tables in the database
SHOW TABLES;

-- Display tables structure
DESCRIBE product_master;
DESCRIBE batch_details;
DESCRIBE rejection_log;
DESCRIBE quality_inspection;

-- Import the dataset in the form of csv file through import wizard

-- Fetch the records
select * from product_master;
select * from batch_details;
select * from quality_inspection;
select * from rejection_log;

