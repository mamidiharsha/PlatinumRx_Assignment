use data_analyst_assessment;

CREATE SCHEMA clinic;

-- ===============================
-- CREATE TABLES
-- ===============================

CREATE TABLE clinic.clinics (
    cid VARCHAR(50) PRIMARY KEY,
    clinic_name VARCHAR(100),
    city VARCHAR(100),
    state VARCHAR(100),
    country VARCHAR(100)
);

CREATE TABLE clinic.customer (
    uid VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    mobile VARCHAR(20)
);

CREATE TABLE clinic.clinic_sales (
    oid VARCHAR(50) PRIMARY KEY,
    uid VARCHAR(50),
    cid VARCHAR(50),
    amount DECIMAL(12,2),
    datetime DATETIME,
    sales_channel VARCHAR(50),
    FOREIGN KEY (uid) REFERENCES clinic.customer(uid),
    FOREIGN KEY (cid) REFERENCES clinic.clinics(cid)
);

CREATE TABLE clinic.expenses (
    eid VARCHAR(50) PRIMARY KEY,
    cid VARCHAR(50),
    description VARCHAR(255),
    amount DECIMAL(12,2),
    datetime DATETIME,
    FOREIGN KEY (cid) REFERENCES clinic.clinics(cid)
);


-- ===============================
-- INSERT INTO clinics
-- ===============================

INSERT INTO clinic.clinics VALUES
('c1', 'XYZ Clinic', 'Hyderabad', 'Telangana', 'India'),
('c2', 'ABC Clinic', 'Hyderabad', 'Telangana', 'India'),
('c3', 'PQR Clinic', 'Bangalore', 'Karnataka', 'India'),
('c4', 'LMN Clinic', 'Bangalore', 'Karnataka', 'India'),
('c5', 'DEF Clinic', 'Chennai', 'Tamil Nadu', 'India');

-- ===============================
-- INSERT INTO customer
-- ===============================

INSERT INTO clinic.customer VALUES
('u1', 'Ravi', '9000000001'),
('u2', 'Sneha', '9000000002'),
('u3', 'Arjun', '9000000003'),
('u4', 'Priya', '9000000004'),
('u5', 'Kiran', '9000000005'),
('u6', 'Anil', '9000000006'),
('u7', 'Divya', '9000000007'),
('u8', 'Rahul', '9000000008'),
('u9', 'Meena', '9000000009'),
('u10', 'Suresh', '9000000010');

-- ===============================
-- INSERT INTO clinic_sales
-- ===============================

INSERT INTO clinic.clinic_sales VALUES
('o1','u1','c1',5000,'2021-10-05','online'),
('o2','u2','c1',7000,'2021-10-10','walk-in'),
('o3','u3','c2',6000,'2021-10-15','referral'),
('o4','u4','c2',8000,'2021-10-20','online'),
('o5','u5','c3',9000,'2021-10-25','walk-in');


INSERT INTO clinic.clinic_sales VALUES
('o6','u1','c1',7500,'2021-11-05','online'),
('o7','u6','c2',6500,'2021-11-10','referral'),
('o8','u7','c3',7000,'2021-11-12','walk-in'),
('o9','u8','c4',8500,'2021-11-18','online'),
('o10','u9','c5',9500,'2021-11-25','walk-in');

INSERT INTO clinic.clinic_sales VALUES
('o11','u2','c1',6000,'2021-12-05','online'),
('o12','u3','c2',7200,'2021-12-10','referral'),
('o13','u4','c3',6800,'2021-12-12','walk-in'),
('o14','u5','c4',8200,'2021-12-18','online'),
('o15','u10','c5',8800,'2021-12-22','walk-in');

-- ===============================
-- INSERT INTO expenses
-- ===============================

INSERT INTO clinic.expenses VALUES
('e1','c1','Rent',2000,'2021-10-01'),
('e2','c2','Rent',2500,'2021-10-01'),
('e3','c3','Supplies',1500,'2021-10-10'),
('e4','c4','Maintenance',1800,'2021-10-15'),
('e5','c5','Utilities',1200,'2021-10-20');

INSERT INTO clinic.expenses VALUES
('e6','c1','Rent',2000,'2021-11-01'),
('e7','c2','Supplies',1700,'2021-11-10'),
('e8','c3','Maintenance',1600,'2021-11-12'),
('e9','c4','Utilities',1400,'2021-11-15'),
('e10','c5','Rent',2200,'2021-11-20');

INSERT INTO clinic.expenses VALUES
('e11','c1','Rent',2000,'2021-12-01'),
('e12','c2','Utilities',1500,'2021-12-05'),
('e13','c3','Supplies',1700,'2021-12-10'),
('e14','c4','Maintenance',1900,'2021-12-15'),
('e15','c5','Rent',2300,'2021-12-20');