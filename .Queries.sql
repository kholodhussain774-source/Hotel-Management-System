USE HotelManagementDB;
GO

-- 1. Display all customers
SELECT *
FROM Customer;
GO

-- 2. Display all rooms
SELECT *
FROM Room;
GO

-- 3. Display available rooms
SELECT *
FROM Room
WHERE room_status = 'Available';
GO

-- 4. Display all bookings
SELECT *
FROM Booking;
GO

-- 5. Display bookings with customer names
SELECT
    Booking.booking_id,
    Customer.full_name,
    Booking.checkin_date,
    Booking.checkout_date,
    Booking.booking_status,
    Booking.total_amount
FROM Booking
INNER JOIN Customer
ON Booking.cust_id = Customer.cust_id;
GO

-- 6. Display payment details
SELECT *
FROM Payment;
GO

-- 7. Calculate total payments
SELECT SUM(pay_paid) AS Total_Payments
FROM Payment;
GO
-- 8. Total Revenue
SELECT SUM(pay_paid) AS Total_Revenue
FROM Payment;

-- 9. Number of Customers
SELECT COUNT(*) AS Total_Customers
FROM Customer;

-- 10. Number of Bookings
SELECT COUNT(*) AS Total_Bookings
FROM Booking;

-- 11. Most Reserved Rooms
SELECT 
    room_id,
    COUNT(*) AS Total_Bookings
FROM Booking
GROUP BY room_id
ORDER BY Total_Bookings DESC;

-- 12. Revenue by Payment Method
SELECT
    pay_method,
    SUM(pay_paid) AS Total_Revenue
FROM Payment
GROUP BY pay_method;
-- 13. Monthly Revenue Analysis
SELECT
    YEAR(pay_date) AS Payment_Year,
    MONTH(pay_date) AS Payment_Month,
    SUM(pay_paid) AS Monthly_Revenue
FROM Payment
GROUP BY
    YEAR(pay_date),
    MONTH(pay_date)
ORDER BY
    Payment_Year,
    Payment_Month;
