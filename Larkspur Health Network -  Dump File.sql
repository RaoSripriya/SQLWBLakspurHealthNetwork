-- Load this file in MySQL Workbench via File > Run SQL Script, or the mysql CLI

SET FOREIGN_KEY_CHECKS=0;
SET NAMES utf8mb4;

CREATE DATABASE IF NOT EXISTS larkspur_health_week3 CHARACTER SET utf8mb4;
USE larkspur_health_week3;

DROP TABLE IF EXISTS dim_patient;
CREATE TABLE dim_patient (
    patient_id VARCHAR(20) PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    home_city VARCHAR(100),
    enrollment_date DATE,
    plan_tier VARCHAR(50)
);

DROP TABLE IF EXISTS dim_service;
CREATE TABLE dim_service (
    service_id VARCHAR(20) PRIMARY KEY,
    service_name VARCHAR(150),
    service_category VARCHAR(100),
    subcategory VARCHAR(100),
    standard_charge DECIMAL(10,2),
    added_date DATE
);

DROP TABLE IF EXISTS dim_channel;
CREATE TABLE dim_channel (
    channel_id VARCHAR(20) PRIMARY KEY,
    channel_name VARCHAR(100),
    channel_type VARCHAR(50),
    launch_date DATE,
    avg_referral_fee_pct DECIMAL(6,4)
);

DROP TABLE IF EXISTS dim_date;
CREATE TABLE dim_date (
    full_date DATE PRIMARY KEY,
    day_name VARCHAR(20),
    is_weekend TINYINT(1),
    month INT,
    year INT
);

DROP TABLE IF EXISTS fact_visits;
CREATE TABLE fact_visits (
    visit_id VARCHAR(20) PRIMARY KEY,
    visit_date DATE,
    day_name VARCHAR(20),
    is_weekend TINYINT(1),
    patient_id VARCHAR(20),
    service_id VARCHAR(20),
    channel_id VARCHAR(20),
    units INT,
    standard_charge DECIMAL(10,2),
    assistance_pct DECIMAL(6,4),
    copay_amount DECIMAL(10,2),
    visit_status VARCHAR(50),
    net_revenue DECIMAL(10,2),
    CONSTRAINT fk_visits_patient FOREIGN KEY (patient_id) REFERENCES dim_patient(patient_id),
    CONSTRAINT fk_visits_service FOREIGN KEY (service_id) REFERENCES dim_service(service_id),
    CONSTRAINT fk_visits_channel FOREIGN KEY (channel_id) REFERENCES dim_channel(channel_id)
);

DROP TABLE IF EXISTS fact_portal_sessions;
CREATE TABLE fact_portal_sessions (
    session_id VARCHAR(20) PRIMARY KEY,
    session_date DATE,
    is_weekend TINYINT(1),
    patient_id VARCHAR(20),
    service_id VARCHAR(20),
    channel_id VARCHAR(20),
    device_type VARCHAR(50),
    pages_viewed INT,
    session_duration_min DECIMAL(8,2),
    booking_started TINYINT(1),
    services_selected INT,
    is_returning_visitor TINYINT(1),
    CONSTRAINT fk_sessions_patient FOREIGN KEY (patient_id) REFERENCES dim_patient(patient_id),
    CONSTRAINT fk_sessions_service FOREIGN KEY (service_id) REFERENCES dim_service(service_id),
    CONSTRAINT fk_sessions_channel FOREIGN KEY (channel_id) REFERENCES dim_channel(channel_id)
);

-- Data for dim_patient (20 rows)
INSERT INTO dim_patient (patient_id, first_name, last_name, home_city, enrollment_date, plan_tier) VALUES
('P001', 'Emily', 'Johnson', 'Austin', '2021-02-10', 'Gold'),
('P002', 'Michael', 'Williams', 'Denver', '2022-06-15', 'Silver'),
('P003', 'Jessica', 'Brown', 'Columbus', '2020-11-03', 'Platinum'),
('P004', 'Daniel', 'Davis', 'Portland', '2024-01-20', 'Bronze'),
('P005', 'Ashley', 'Miller', 'Nashville', '2021-08-30', 'Gold'),
('P006', 'Matthew', 'Wilson', 'Providence', '2024-09-12', 'Bronze'),
('P007', 'Sarah', 'Moore', 'Sacramento', '2022-03-05', 'Silver'),
('P008', 'Christopher', 'Taylor', 'Charlotte', '2020-05-18', 'Platinum'),
('P009', 'Amanda', 'Anderson', 'Kansas City', '2024-11-01', 'Bronze'),
('P010', 'Joshua', 'Thomas', 'Milwaukee', '2021-12-22', 'Gold'),
('P011', 'Stephanie', 'Jackson', 'Richmond', '2022-07-09', 'Silver'),
('P012', 'Andrew', 'White', 'Boise', '2020-09-14', 'Platinum'),
('P013', 'Melissa', 'Harris', 'Omaha', '2024-04-25', 'Bronze'),
('P014', 'Ryan', 'Martin', 'Tucson', '2021-10-11', 'Gold'),
('P015', 'Nicole', 'Thompson', 'Louisville', '2022-02-17', 'Silver'),
('P016', 'Brandon', 'Garcia', 'Albuquerque', '2020-07-29', 'Platinum'),
('P017', 'Lauren', 'Martinez', 'Spokane', '2024-06-08', 'Bronze'),
('P018', 'Kevin', 'Robinson', 'Des Moines', '2023-12-19', 'Silver'),
('P019', 'Rachel', 'Clark', 'Tulsa', '2024-03-14', 'Bronze'),
('P020', 'Tyler', 'Rodriguez', 'Fresno', '2022-05-27', 'Gold');

-- Data for dim_service (18 rows)
INSERT INTO dim_service (service_id, service_name, service_category, subcategory, standard_charge, added_date) VALUES
('SV01', 'Office Visit - Established Patient', 'Primary Care', 'Established Visit', 89.0, '2019-03-01'),
('SV02', 'Office Visit - New Patient', 'Primary Care', 'New Visit', 149.0, '2019-03-01'),
('SV03', 'Annual Physical Exam', 'Primary Care', 'Preventive', 210.0, '2019-05-14'),
('SV04', 'Wellness Screening', 'Primary Care', 'Preventive', 120.0, '2021-02-11'),
('SV05', 'Chronic Care Management', 'Primary Care', 'Chronic Care', 175.0, '2020-09-20'),
('SV06', 'Initial PT Evaluation', 'Physical Therapy', 'Evaluation', 165.0, '2020-06-18'),
('SV07', 'PT Treatment Session', 'Physical Therapy', 'Treatment', 95.0, '2020-11-30'),
('SV08', 'Post-Surgical Rehab Program', 'Physical Therapy', 'Rehab Program', 320.0, '2020-01-15'),
('SV09', 'Sports Injury Assessment', 'Physical Therapy', 'Assessment', 140.0, '2021-08-22'),
('SV10', 'Dry Needling Session', 'Physical Therapy', 'Treatment', 110.0, '2022-04-09'),
('SV11', 'Comprehensive Metabolic Panel', 'Diagnostics & Labs', 'Blood Test', 85.0, '2022-07-01'),
('SV12', 'Lipid Panel', 'Diagnostics & Labs', 'Blood Test', 65.0, '2023-01-10'),
('SV13', 'Basic Blood Draw', 'Diagnostics & Labs', 'Specimen', 35.0, '2021-12-05'),
('SV14', 'Diagnostic X-Ray', 'Diagnostics & Labs', 'Imaging', 120.0, '2022-05-19'),
('SV15', 'Therapy Session - 60 min', 'Behavioral Health', 'Therapy', 130.0, '2022-03-28'),
('SV16', 'Group Therapy Session', 'Behavioral Health', 'Therapy', 60.0, '2022-11-14'),
('SV17', 'Psychiatric Evaluation', 'Behavioral Health', 'Evaluation', 250.0, '2023-02-08'),
('SV18', 'Medication Management Visit', 'Behavioral Health', 'Med Mgmt', 90.0, '2021-09-17');

-- Data for dim_channel (4 rows)
INSERT INTO dim_channel (channel_id, channel_name, channel_type, launch_date, avg_referral_fee_pct) VALUES
('CH1', 'Patient Portal', 'Owned', '2019-02-01', 0.0),
('CH2', 'Mobile App', 'Owned', '2021-05-01', 0.0),
('CH3', 'Referral Network', 'Third-Party', '2020-07-10', 11.0),
('CH4', 'Community Outreach', 'Third-Party', '2023-08-01', 7.0);

-- Data for dim_date (21 rows)
INSERT INTO dim_date (full_date, day_name, is_weekend, month, year) VALUES
('2025-05-05', 'Monday', 0, 5, 2025),
('2025-05-06', 'Tuesday', 0, 5, 2025),
('2025-05-07', 'Wednesday', 0, 5, 2025),
('2025-05-08', 'Thursday', 0, 5, 2025),
('2025-05-09', 'Friday', 0, 5, 2025),
('2025-05-10', 'Saturday', 1, 5, 2025),
('2025-05-11', 'Sunday', 1, 5, 2025),
('2025-05-12', 'Monday', 0, 5, 2025),
('2025-05-13', 'Tuesday', 0, 5, 2025),
('2025-05-14', 'Wednesday', 0, 5, 2025),
('2025-05-15', 'Thursday', 0, 5, 2025),
('2025-05-16', 'Friday', 0, 5, 2025),
('2025-05-17', 'Saturday', 1, 5, 2025),
('2025-05-18', 'Sunday', 1, 5, 2025),
('2025-05-19', 'Monday', 0, 5, 2025),
('2025-05-20', 'Tuesday', 0, 5, 2025),
('2025-05-21', 'Wednesday', 0, 5, 2025),
('2025-05-22', 'Thursday', 0, 5, 2025),
('2025-05-23', 'Friday', 0, 5, 2025),
('2025-05-24', 'Saturday', 1, 5, 2025),
('2025-05-25', 'Sunday', 1, 5, 2025);

-- Data for fact_visits (68 rows)
INSERT INTO fact_visits (visit_id, visit_date, day_name, is_weekend, patient_id, service_id, channel_id, units, standard_charge, assistance_pct, copay_amount, visit_status, net_revenue) VALUES
('V0001', '2025-05-19', 'Monday', 0, 'P001', 'SV08', 'CH1', 1, 320.0, 0.0, 15.0, 'Completed', 335.0),
('V0002', '2025-05-06', 'Tuesday', 0, 'P001', 'SV03', 'CH2', 1, 210.0, 5.0, 0.0, 'Completed', 199.5),
('V0003', '2025-05-12', 'Monday', 0, 'P001', 'SV05', 'CH2', 1, 175.0, 10.0, 10.0, 'Completed', 167.5),
('V0004', '2025-05-24', 'Saturday', 1, 'P001', 'SV07', 'CH2', 2, 95.0, 0.0, 0.0, 'Completed', 190.0),
('V0005', '2025-05-05', 'Monday', 0, 'P003', 'SV17', 'CH1', 1, 250.0, 5.0, 0.0, 'Completed', 237.5),
('V0006', '2025-05-19', 'Monday', 0, 'P003', 'SV03', 'CH1', 1, 210.0, 10.0, 5.0, 'Completed', 194.0),
('V0007', '2025-05-21', 'Wednesday', 0, 'P008', 'SV08', 'CH1', 1, 320.0, 5.0, 0.0, 'Completed', 304.0),
('V0008', '2025-05-07', 'Wednesday', 0, 'P008', 'SV06', 'CH4', 1, 165.0, 0.0, 0.0, 'Completed', 165.0),
('V0009', '2025-05-17', 'Saturday', 1, 'P002', 'SV03', 'CH1', 1, 210.0, 0.0, 6.0, 'Completed', 216.0),
('V0010', '2025-05-08', 'Thursday', 0, 'P002', 'SV01', 'CH3', 1, 89.0, 5.0, 0.0, 'Completed', 84.55),
('V0011', '2025-05-22', 'Thursday', 0, 'P002', 'SV11', 'CH4', 1, 85.0, 0.0, 0.0, 'Completed', 85.0),
('V0012', '2025-05-11', 'Sunday', 1, 'P005', 'SV05', 'CH1', 1, 175.0, 0.0, 0.0, 'Completed', 175.0),
('V0013', '2025-05-20', 'Tuesday', 0, 'P005', 'SV14', 'CH4', 1, 120.0, 5.0, 0.0, 'Completed', 114.0),
('V0014', '2025-05-14', 'Wednesday', 0, 'P010', 'SV06', 'CH1', 1, 165.0, 0.0, 0.0, 'Completed', 165.0),
('V0015', '2025-05-18', 'Sunday', 1, 'P010', 'SV10', 'CH3', 1, 110.0, 0.0, 0.0, 'Completed', 110.0),
('V0016', '2025-05-14', 'Wednesday', 0, 'P016', 'SV14', 'CH4', 1, 120.0, 0.0, 5.0, 'Completed', 125.0),
('V0017', '2025-05-16', 'Friday', 0, 'P016', 'SV18', 'CH1', 1, 90.0, 0.0, 0.0, 'Completed', 90.0),
('V0018', '2025-05-15', 'Thursday', 0, 'P012', 'SV02', 'CH3', 1, 149.0, 0.0, 0.0, 'Completed', 149.0),
('V0019', '2025-05-09', 'Friday', 0, 'P012', 'SV07', 'CH1', 1, 95.0, 0.0, 0.0, 'Completed', 95.0),
('V0020', '2025-05-18', 'Sunday', 1, 'P007', 'SV09', 'CH1', 1, 140.0, 0.0, 0.0, 'Completed', 140.0),
('V0021', '2025-05-20', 'Tuesday', 0, 'P007', 'SV01', 'CH2', 1, 89.0, 0.0, 6.0, 'Completed', 95.0),
('V0022', '2025-05-12', 'Monday', 0, 'P014', 'SV08', 'CH2', 1, 320.0, 20.0, 8.0, 'Completed', 264.0),
('V0023', '2025-05-17', 'Saturday', 1, 'P014', 'SV13', 'CH1', 1, 35.0, 30.0, 0.0, 'Completed', 24.5),
('V0024', '2025-05-10', 'Saturday', 1, 'P011', 'SV07', 'CH1', 2, 95.0, 15.0, 8.0, 'Completed', 169.5),
('V0025', '2025-05-13', 'Tuesday', 0, 'P011', 'SV13', 'CH3', 1, 35.0, 20.0, 0.0, 'Completed', 28.0),
('V0026', '2025-05-24', 'Saturday', 1, 'P004', 'SV04', 'CH3', 1, 120.0, 0.0, 0.0, 'Completed', 120.0),
('V0027', '2025-05-25', 'Sunday', 1, 'P004', 'SV01', 'CH2', 1, 89.0, 0.0, 0.0, 'Completed', 89.0),
('V0028', '2025-05-18', 'Sunday', 1, 'P004', 'SV12', 'CH2', 1, 65.0, 10.0, 0.0, 'Completed', 58.5),
('V0029', '2025-05-19', 'Monday', 0, 'P017', 'SV02', 'CH4', 1, 149.0, 0.0, 0.0, 'Completed', 149.0),
('V0030', '2025-05-06', 'Tuesday', 0, 'P017', 'SV13', 'CH2', 1, 35.0, 30.0, 0.0, 'Completed', 24.5),
('V0031', '2025-05-05', 'Monday', 0, 'P013', 'SV01', 'CH4', 1, 89.0, 5.0, 0.0, 'Completed', 84.55),
('V0032', '2025-05-19', 'Monday', 0, 'P013', 'SV12', 'CH3', 1, 65.0, 0.0, 0.0, 'Completed', 65.0),
('V0033', '2025-05-16', 'Friday', 0, 'P009', 'SV04', 'CH1', 1, 120.0, 0.0, 0.0, 'Completed', 120.0),
('V0034', '2025-05-25', 'Sunday', 1, 'P009', 'SV13', 'CH3', 1, 35.0, 30.0, 0.0, 'Completed', 24.5),
('V0035', '2025-05-09', 'Friday', 0, 'P006', 'SV11', 'CH1', 1, 85.0, 0.0, 0.0, 'Completed', 85.0),
('V0036', '2025-05-15', 'Thursday', 0, 'P006', 'SV13', 'CH3', 1, 35.0, 40.0, 0.0, 'Completed', 21.0),
('V0037', '2025-05-11', 'Sunday', 1, 'P015', 'SV12', 'CH4', 1, 65.0, 10.0, 0.0, 'Completed', 58.5),
('V0038', '2025-05-17', 'Saturday', 1, 'P015', 'SV16', 'CH1', 1, 60.0, 0.0, 0.0, 'Completed', 60.0),
('V0039', '2025-05-08', 'Thursday', 0, 'P002', 'SV05', 'CH2', 1, 175.0, 15.0, 0.0, 'Completed', 148.75),
('V0040', '2025-05-07', 'Wednesday', 0, 'P005', 'SV03', 'CH1', 1, 210.0, 15.0, 0.0, 'Completed', 178.5),
('V0041', '2025-05-21', 'Wednesday', 0, 'P010', 'SV05', 'CH2', 1, 175.0, 20.0, 10.0, 'Completed', 150.0),
('V0042', '2025-05-13', 'Tuesday', 0, 'P003', 'SV05', 'CH2', 1, 175.0, 0.0, 0.0, 'Completed', 175.0),
('V0043', '2025-05-25', 'Sunday', 1, 'P008', 'SV03', 'CH2', 1, 210.0, 0.0, 0.0, 'Completed', 210.0),
('V0044', '2025-05-22', 'Thursday', 0, 'P016', 'SV08', 'CH1', 1, 320.0, 15.0, 0.0, 'Completed', 272.0),
('V0045', '2025-05-11', 'Sunday', 1, 'P012', 'SV14', 'CH2', 1, 120.0, 0.0, 0.0, 'Completed', 120.0),
('V0046', '2025-05-06', 'Tuesday', 0, 'P007', 'SV11', 'CH1', 1, 85.0, 5.0, 0.0, 'Completed', 80.75),
('V0047', '2025-05-06', 'Tuesday', 0, 'P001', 'SV14', 'CH4', 1, 120.0, 0.0, 0.0, 'Completed', 120.0),
('V0048', '2025-05-08', 'Thursday', 0, 'P014', 'SV11', 'CH2', 1, 85.0, 5.0, 0.0, 'Completed', 80.75),
('V0049', '2025-05-20', 'Tuesday', 0, 'P011', 'SV14', 'CH3', 1, 120.0, 0.0, 0.0, 'Completed', 120.0),
('V0050', '2025-05-10', 'Saturday', 1, 'P004', 'SV13', 'CH2', 1, 35.0, 40.0, 0.0, 'Completed', 21.0),
('V0051', '2025-05-23', 'Friday', 0, 'P017', 'SV12', 'CH4', 1, 65.0, 0.0, 0.0, 'Completed', 65.0),
('V0052', '2025-05-23', 'Friday', 0, 'P013', 'SV14', 'CH1', 1, 120.0, 0.0, 0.0, 'Completed', 120.0),
('V0053', '2025-05-14', 'Wednesday', 0, 'P009', 'SV11', 'CH2', 1, 85.0, 0.0, 0.0, 'Completed', 85.0),
('V0054', '2025-05-23', 'Friday', 0, 'P006', 'SV01', 'CH3', 1, 89.0, 0.0, 0.0, 'Completed', 89.0),
('V0055', '2025-05-24', 'Saturday', 1, 'P015', 'SV13', 'CH1', 1, 35.0, 30.0, 0.0, 'Completed', 24.5),
('V0056', '2025-05-16', 'Friday', 0, 'P002', 'SV13', 'CH2', 1, 35.0, 35.0, 0.0, 'Completed', 22.75),
('V0057', '2025-05-05', 'Monday', 0, 'P005', 'SV07', 'CH4', 1, 95.0, 0.0, 0.0, 'Completed', 95.0),
('V0058', '2025-05-07', 'Wednesday', 0, 'P010', 'SV12', 'CH3', 1, 65.0, 5.0, 0.0, 'Completed', 61.75),
('V0059', '2025-05-25', 'Sunday', 1, 'P003', 'SV15', 'CH3', 1, 130.0, 0.0, 0.0, 'Completed', 130.0),
('V0060', '2025-05-21', 'Wednesday', 0, 'P007', 'SV14', 'CH2', 1, 120.0, 0.0, 0.0, 'Completed', 120.0),
('V0061', '2025-05-10', 'Saturday', 1, 'P002', 'SV01', 'CH1', 1, 89.0, 0.0, 0.0, 'Cancelled', NULL),
('V0062', '2025-05-15', 'Thursday', 0, 'P005', 'SV06', 'CH2', 1, 165.0, 0.0, 0.0, 'Cancelled', NULL),
('V0063', '2025-05-06', 'Tuesday', 0, 'P012', 'SV05', 'CH1', 1, 175.0, 0.0, 0.0, 'Cancelled', NULL),
('V0064', '2025-05-09', 'Friday', 0, 'P016', 'SV11', 'CH1', 1, 85.0, 0.0, 0.0, 'Cancelled', NULL),
('V0065', '2025-05-22', 'Thursday', 0, 'P001', 'SV15', 'CH1', 1, 130.0, 0.0, 0.0, 'No-Show', NULL),
('V0066', '2025-05-13', 'Tuesday', 0, 'P010', 'SV17', 'CH2', 1, 250.0, 0.0, 0.0, 'No-Show', NULL),
('V0067', '2025-05-12', 'Monday', 0, 'P004', 'SV18', 'CH4', 1, 90.0, 0.0, 0.0, 'No-Show', NULL),
('V0068', '2025-05-20', 'Tuesday', 0, 'P008', 'SV16', 'CH1', 1, 60.0, 0.0, 0.0, 'No-Show', NULL);

-- Data for fact_portal_sessions (36 rows)
INSERT INTO fact_portal_sessions (session_id, session_date, is_weekend, patient_id, service_id, channel_id, device_type, pages_viewed, session_duration_min, booking_started, services_selected, is_returning_visitor) VALUES
('S0001', '2025-05-06', 0, 'P003', 'SV17', 'CH1', 'Desktop', 9, 14.0, 1, 1, 1),
('S0002', '2025-05-09', 0, 'P011', 'SV15', 'CH1', 'Mobile', 7, 10.5, 1, 1, 0),
('S0003', '2025-05-07', 0, 'P018', 'SV17', 'CH2', 'Mobile', 8, 12.0, 1, 1, 0),
('S0004', '2025-05-07', 0, 'P019', 'SV15', 'CH1', 'Desktop', 6, 9.0, 1, 1, 0),
('S0005', '2025-05-16', 0, 'P020', 'SV18', 'CH2', 'Mobile', 5, 7.5, 1, 1, 0),
('S0006', '2025-05-18', 1, 'P002', 'SV15', 'CH1', 'Desktop', 7, 11.0, 1, 2, 1),
('S0007', '2025-05-05', 0, 'P006', 'SV17', 'CH1', 'Tablet', 6, 8.5, 1, 1, 0),
('S0008', '2025-05-17', 1, 'P009', 'SV18', 'CH1', 'Mobile', 5, 7.0, 1, 1, 0),
('S0009', '2025-05-08', 0, 'P013', 'SV15', 'CH2', 'Desktop', 8, 13.0, 1, 1, 0),
('S0010', '2025-05-11', 1, 'P017', 'SV15', 'CH1', 'Mobile', 6, 9.5, 1, 2, 0),
('S0011', '2025-05-05', 0, 'P001', 'SV03', 'CH1', 'Desktop', 10, 15.0, 1, 1, 1),
('S0012', '2025-05-16', 0, 'P002', 'SV03', 'CH1', 'Desktop', 8, 12.0, 1, 1, 1),
('S0013', '2025-05-06', 0, 'P005', 'SV03', 'CH2', 'Mobile', 7, 10.0, 1, 1, 1),
('S0014', '2025-05-23', 0, 'P004', 'SV04', 'CH1', 'Tablet', 6, 9.0, 1, 1, 0),
('S0015', '2025-05-15', 0, 'P009', 'SV04', 'CH1', 'Desktop', 5, 8.0, 1, 1, 0),
('S0016', '2025-05-09', 0, 'P018', 'SV02', 'CH2', 'Mobile', 6, 9.0, 1, 1, 0),
('S0017', '2025-05-23', 0, 'P001', 'SV07', 'CH1', 'Desktop', 8, 12.0, 1, 2, 1),
('S0018', '2025-05-13', 0, 'P010', 'SV06', 'CH1', 'Desktop', 7, 11.0, 1, 1, 1),
('S0019', '2025-05-06', 0, 'P008', 'SV06', 'CH2', 'Mobile', 6, 10.0, 1, 1, 1),
('S0020', '2025-05-17', 1, 'P007', 'SV09', 'CH1', 'Desktop', 7, 10.5, 1, 1, 0),
('S0021', '2025-05-06', 0, 'P019', 'SV07', 'CH1', 'Tablet', 5, 8.0, 1, 1, 0),
('S0022', '2025-05-19', 0, 'P005', 'SV14', 'CH2', 'Mobile', 6, 9.0, 1, 1, 1),
('S0023', '2025-05-10', 1, 'P012', 'SV14', 'CH1', 'Desktop', 5, 8.5, 1, 1, 1),
('S0024', '2025-05-08', 0, 'P006', 'SV11', 'CH1', 'Desktop', 6, 9.5, 1, 1, 0),
('S0025', '2025-05-21', 0, 'P002', 'SV11', 'CH1', 'Mobile', 5, 8.0, 1, 1, 1),
('S0026', '2025-05-19', 0, 'P020', 'SV13', 'CH2', 'Mobile', 4, 6.0, 1, 1, 0),
('S0027', '2025-05-10', 1, 'P001', 'SV05', 'CH1', 'Desktop', 4, 5.0, 0, 0, 1),
('S0028', '2025-05-11', 1, 'P003', 'SV03', 'CH2', 'Mobile', 3, 4.0, 0, 0, 1),
('S0029', '2025-05-12', 0, 'P007', 'SV01', 'CH1', 'Desktop', 5, 6.0, 0, 0, 0),
('S0030', '2025-05-14', 0, 'P010', 'SV10', 'CH1', 'Tablet', 2, 3.0, 0, 0, 1),
('S0031', '2025-05-13', 0, 'P014', 'SV08', 'CH2', 'Mobile', 4, 5.5, 0, 0, 1),
('S0032', '2025-05-15', 0, 'P016', 'SV18', 'CH1', 'Desktop', 3, 4.5, 0, 0, 0),
('S0033', '2025-05-20', 0, 'P018', 'SV04', 'CH1', 'Mobile', 2, 3.5, 0, 0, 0),
('S0034', '2025-05-22', 0, 'P011', 'SV12', 'CH1', 'Desktop', 4, 5.0, 0, 0, 1),
('S0035', '2025-05-24', 1, 'P013', 'SV01', 'CH2', 'Mobile', 3, 4.0, 0, 0, 0),
('S0036', '2025-05-18', 1, 'P015', 'SV16', 'CH1', 'Tablet', 2, 3.0, 0, 0, 0);

SET FOREIGN_KEY_CHECKS=1;