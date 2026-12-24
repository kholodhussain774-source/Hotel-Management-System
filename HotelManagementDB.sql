CREATE DATABASE HotelManagementDB;
GO

USE HotelManagementDB;
GO

-- 1. Department Table
CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    leader_id INT NULL,
    description VARCHAR(255)
);
GO

-- 2. Employee Table
CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    emp_email VARCHAR(100),
    job_title VARCHAR(100),
    hire_date DATE,
    salary DECIMAL(10,2),
    dept_id INT,
    leader_id INT,
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
);
GO

-- 3. Room Type Table
CREATE TABLE Room_Type (
    type_id INT PRIMARY KEY,
    type_name VARCHAR(50) NOT NULL,
    price_per_night DECIMAL(10,2),
    capacity INT,
    description VARCHAR(255)
);
GO

-- 4. Room Table
CREATE TABLE Room (
    room_id INT PRIMARY KEY,
    type_id INT,
    room_number INT NOT NULL,
    floor_number INT,
    room_status VARCHAR(30),
    description VARCHAR(255),
    FOREIGN KEY (type_id) REFERENCES Room_Type(type_id)
);
GO

-- 5. Customer Table
CREATE TABLE Customer (
    cust_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    address VARCHAR(255),
    nationality VARCHAR(50),
    national_id VARCHAR(30),
    id_passport_number VARCHAR(50)
);
GO
-- 6. Booking Table
CREATE TABLE Booking (
    booking_id INT PRIMARY KEY,
    booking_date DATE,
    checkin_date DATE,
    checkout_date DATE,
    booking_status VARCHAR(30),
    total_amount DECIMAL(10,2),
    room_id INT,
    cust_id INT,
    FOREIGN KEY (room_id) REFERENCES Room(room_id),
    FOREIGN KEY (cust_id) REFERENCES Customer(cust_id)
);
GO

-- 7. Payment Table
CREATE TABLE Payment (
    pay_id INT PRIMARY KEY,
    pay_date DATE,
    pay_status VARCHAR(30),
    pay_method VARCHAR(50),
    pay_paid DECIMAL(10,2),
    booking_id INT,
    FOREIGN KEY (booking_id) REFERENCES Booking(booking_id)
);
GO

-- 8. Feedback Table
CREATE TABLE Feedback (
    comment VARCHAR(500),
    rate INT,
    cust_id INT,
    booking_id INT,
    PRIMARY KEY (cust_id, booking_id),
    FOREIGN KEY (cust_id) REFERENCES Customer(cust_id),
    FOREIGN KEY (booking_id) REFERENCES Booking(booking_id)
);
GO

-- 9. Staff Table
CREATE TABLE Staff (
    staff_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    job_title VARCHAR(100),
    shift_time VARCHAR(50),
    hire_date DATE,
    salary DECIMAL(10,2),
    emp_id INT,
    FOREIGN KEY (emp_id) REFERENCES Employee(emp_id)
);
GO

-- 10. Staff Phone Table
CREATE TABLE Staff_Phone (
    phone1 VARCHAR(20),
    phone2 VARCHAR(20),
    staff_id INT,
    PRIMARY KEY (staff_id, phone1),
    FOREIGN KEY (staff_id) REFERENCES Staff(staff_id)
);
GO
-- 11. Customer Phone Table
CREATE TABLE Cust_Phone (
    phone1 VARCHAR(20),
    phone2 VARCHAR(20),
    cust_id INT,
    PRIMARY KEY (cust_id, phone1),
    FOREIGN KEY (cust_id) REFERENCES Customer(cust_id)
);
GO

-- 12. Available Services Table
CREATE TABLE Available_Services (
    service_id INT PRIMARY KEY,
    ser_description VARCHAR(255),
    ser_price DECIMAL(10,2),
    ser_amount INT,
    available_status VARCHAR(30),
    staff_id INT,
    FOREIGN KEY (staff_id) REFERENCES Staff(staff_id)
);
GO

-- 13. Services Table
CREATE TABLE Services (
    ser_id INT PRIMARY KEY,
    ser_date DATE,
    quantity INT,
    ser_cost DECIMAL(10,2),
    service_id INT,
    cust_id INT,
    FOREIGN KEY (service_id) REFERENCES Available_Services(service_id),
    FOREIGN KEY (cust_id) REFERENCES Customer(cust_id)
);
GO

-- 14. Provides Table
CREATE TABLE Provides (
    service_id INT,
    staff_id INT,
    PRIMARY KEY (service_id, staff_id),
    FOREIGN KEY (service_id) REFERENCES Available_Services(service_id),
    FOREIGN KEY (staff_id) REFERENCES Staff(staff_id)
);
GO

-- 15. Help Table
CREATE TABLE Help (
    cust_id INT,
    staff_id INT,
    service_id INT,
    PRIMARY KEY (cust_id, staff_id, service_id),
    FOREIGN KEY (cust_id) REFERENCES Customer(cust_id),
    FOREIGN KEY (staff_id) REFERENCES Staff(staff_id),
    FOREIGN KEY (service_id) REFERENCES Available_Services(service_id)
);
GO
-- 16. Employee Phone Table
CREATE TABLE Emp_Phone (
    phone1 VARCHAR(20),
    phone2 VARCHAR(20),
    emp_id INT,
    PRIMARY KEY (emp_id, phone1),
    FOREIGN KEY (emp_id) REFERENCES Employee(emp_id)
);
GO

-- 17. Request Table
CREATE TABLE Request (
    cust_id INT,
    service_id INT,
    PRIMARY KEY (cust_id, service_id),
    FOREIGN KEY (cust_id) REFERENCES Customer(cust_id),
    FOREIGN KEY (service_id) REFERENCES Available_Services(service_id)
);
GO

-- 18. Customer Employee Service Relationship
CREATE TABLE Customer_Employee_Service (
    cust_id INT,
    emp_id INT,
    PRIMARY KEY (cust_id, emp_id),
    FOREIGN KEY (cust_id) REFERENCES Customer(cust_id),
    FOREIGN KEY (emp_id) REFERENCES Employee(emp_id)
);
GO
ALTER TABLE Employee
ADD CONSTRAINT FK_Employee_Leader
FOREIGN KEY (leader_id)
REFERENCES Employee(emp_id);

ALTER TABLE Department
ADD CONSTRAINT FK_Department_Leader
FOREIGN KEY (leader_id)
REFERENCES Employee(emp_id);
-- Data Validation Constraints

ALTER TABLE Room
ADD CONSTRAINT UQ_Room_Number
UNIQUE (room_number);

ALTER TABLE Customer
ADD CONSTRAINT UQ_Customer_Email
UNIQUE (email);

ALTER TABLE Feedback
ADD CONSTRAINT CHK_Feedback_Rate
CHECK (rate BETWEEN 1 AND 5);

ALTER TABLE Booking
ADD CONSTRAINT CHK_Booking_Dates
CHECK (checkout_date > checkin_date);

ALTER TABLE Payment
ADD CONSTRAINT CHK_Payment_Amount
CHECK (pay_paid >= 0);
