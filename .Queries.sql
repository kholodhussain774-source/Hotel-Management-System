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
