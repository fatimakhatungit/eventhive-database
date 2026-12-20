
-- ============================================
--  EventHive
-- Database: PostgreSQL
-- Part 2: SQL Queries
-- ============================================


-- ============================================
-- Query 1: Booking History
-- Purpose:
-- Show every booking with attendee and event
-- information, including cancelled bookings.
-- Required: INNER JOIN
-- ============================================

SELECT
    b.id AS booking_id,
    u.name AS attendee_name,
    e.id AS event_id,
    e.title AS event_title,
    b.tickets_booked AS tickets_booked,
    b.total_price AS total_price,
    b.status AS status
FROM bookings AS b
INNER JOIN users AS u
    ON u.id = b.attendee_id
INNER JOIN events AS e
    ON e.id = b.event_id
ORDER BY b.id ASC;


-- ============================================
-- Query 2: Events with No Booking History 
-- Purpose:
-- Find events that have never received any booking.
-- Events with only cancelled bookings are excluded.
-- Required: NOT EXISTS
-- ============================================

SELECT
    e.id AS event_id,
    e.title AS title,
    e.category AS category
FROM events AS e
WHERE NOT EXISTS (
    SELECT 1
    FROM bookings AS b
    WHERE b.event_id = e.id
)
ORDER BY e.id ASC;


-- ============================================
-- Query 3: Available Tech Events
-- Purpose:
-- Find tech events with available seats,
-- starting on or after 1 February 2027 at 09:00
-- Dhaka time (UTC+06:00).
-- Required: WHERE, AND, ORDER BY
-- ============================================

SELECT
    e.id AS event_id,
    e.title AS title,
    e.available_seats AS available_seats,
    e.price AS price
FROM events AS e
WHERE e.category = 'tech'
  AND e.available_seats > 0
  AND e.date >= TIMESTAMPTZ '2027-02-01 09:00:00+06'
ORDER BY e.date ASC, e.id ASC;


-- ============================================
-- Query 4: Ticket Sales and Revenue 
-- Purpose:
-- Show confirmed booking count, tickets sold,
-- and revenue for events with more than
-- two confirmed bookings.
-- Keep events with the same title separate.
-- Required: WHERE, GROUP BY, HAVING, COUNT, SUM
-- ============================================

SELECT
    e.id AS event_id,
    e.title AS title,
    COUNT(b.id) AS confirmed_bookings,
    SUM(b.tickets_booked) AS tickets_sold,
    SUM(b.total_price) AS revenue
FROM events AS e
INNER JOIN bookings AS b
    ON b.event_id = e.id
WHERE b.status = 'confirmed'
GROUP BY e.id, e.title
HAVING COUNT(b.id) > 2
ORDER BY revenue DESC, event_id ASC;
