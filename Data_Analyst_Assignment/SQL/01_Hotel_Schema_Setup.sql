create database data_analyst_assessment;

use data_analyst_assessment;
CREATE SCHEMA hotel;

-- ===============================
-- CREATE TABLES
-- ===============================

CREATE TABLE hotel.users (
    user_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    phone_number VARCHAR(20),
    mail_id VARCHAR(100),
    billing_address VARCHAR(255)
);

CREATE TABLE hotel.bookings (
    booking_id VARCHAR(50) PRIMARY KEY,
    booking_date DATETIME,
    room_no VARCHAR(50),
    user_id VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES hotel.users(user_id)
);

CREATE TABLE hotel.items (
    item_id VARCHAR(50) PRIMARY KEY,
    item_name VARCHAR(100),
    item_rate DECIMAL(10,2)
);

CREATE TABLE hotel.booking_commercials (
    id VARCHAR(50) PRIMARY KEY,
    booking_id VARCHAR(50),
    bill_id VARCHAR(50),
    bill_date DATETIME,
    item_id VARCHAR(50),
    item_quantity DECIMAL(10,2),
    FOREIGN KEY (booking_id) REFERENCES hotel.bookings(booking_id),
    FOREIGN KEY (item_id) REFERENCES hotel.items(item_id)
);

-- ===============================
-- INSERT DATA
-- ===============================

-- USERS
INSERT INTO hotel.users VALUES
('u1','John Doe','9700000001','john@example.com','Hyderabad'),
('u2','Alice Smith','9700000002','alice@example.com','Bangalore'),
('u3','Bob Lee','9700000003','bob@example.com','Chennai');

-- ITEMS
INSERT INTO hotel.items VALUES
('i1','Tawa Paratha',18),
('i2','Mix Veg',89),
('i3','Paneer Butter Masala',150),
('i4','Tea',20),
('i5','Coffee',30);

INSERT INTO hotel.bookings VALUES
('b1','2021-10-10 10:00:00','rm101','u1'),
('b2','2021-10-20 11:00:00','rm102','u2'),

('b3','2021-11-05 12:00:00','rm103','u1'),
('b4','2021-11-15 14:00:00','rm104','u2'),

('b5','2021-12-01 09:00:00','rm105','u3'),
('b6','2021-12-10 10:00:00','rm106','u1');


INSERT INTO hotel.booking_commercials VALUES
('c1','b1','bill1','2021-10-10','i1',5),
('c2','b1','bill1','2021-10-10','i2',2),

('c3','b2','bill2','2021-10-20','i3',8), 
('c4','b2','bill2','2021-10-20','i2',3);

INSERT INTO hotel.booking_commercials VALUES
('c5','b3','bill3','2021-11-05','i3',4),
('c6','b3','bill3','2021-11-05','i4',3),

('c7','b4','bill4','2021-11-15','i2',6),
('c8','b4','bill4','2021-11-15','i5',2);


INSERT INTO hotel.booking_commercials VALUES
('c9','b5','bill5','2021-12-01','i1',10),
('c10','b5','bill5','2021-12-01','i4',5),

('c11','b6','bill6','2021-12-10','i3',3),
('c12','b6','bill6','2021-12-10','i2',4);