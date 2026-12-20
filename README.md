# EventHive – Database Design & SQL Queries

## Project Overview

EventHive is a PostgreSQL database project for an event booking system. It manages users, events, and ticket bookings in a structured way.

The main goal of this project is to design a relational database and write SQL queries to retrieve useful information about booking history, available events, ticket sales, and revenue.

The project demonstrates database concepts such as Primary Keys, Foreign Keys, constraints, relationships, JOINs, filtering, and grouping.

---

## Design Considerations

- The database has three main tables: `users`, `events`, and `bookings`.
- Both attendees and organizers can book events.
- An organizer cannot book their own event.
- One organizer can create multiple events, but each event belongs to one organizer.
- A user can book the same event multiple times.
- Event titles are not unique, so different events can have the same title.
- Every table has a Primary Key named `id`.
- Foreign Keys maintain relationships between the tables.
- User email addresses must be unique.
- Event capacity must be greater than zero.
- Available seats must stay between zero and total seats.
- Ticket prices cannot be negative and use two decimal places.
- A booking must contain at least one ticket.
- A booking stores the total price at booking time. Later event price changes do not affect existing bookings.
- Confirmed bookings reduce available seats, while cancellations restore them.
- Cancelled bookings remain in the database as booking history but are excluded from ticket sales and revenue.
- Passwords are stored as hashed values, not plain text.
- Every table has `created_at` and `updated_at` timestamps that are populated automatically. The `updated_at` value is refreshed when a record changes.

---

## Database Tables

### 1. Users Table

The `users` table stores information about attendees and organizers.

**Attributes:**

- `id` – Primary Key, auto-generated.
- `name` – User's name.
- `email` – Required and unique email address.
- `password` – Hashed password.
- `role` – User role (`attendee` or `organizer`), default `attendee`.
- `created_at` – Automatically populated creation timestamp.
- `updated_at` – Automatically populated and refreshed update timestamp.

### 2. Events Table

The `events` table stores event information and ticket availability.

**Attributes:**

- `id` – Primary Key, auto-generated.
- `title` – Event title; not unique.
- `description` – Event description.
- `category` – Event category.
- `date` – Event date and time, stored with timezone.
- `location` – Event location.
- `total_seats` – Total event capacity; must be greater than zero.
- `available_seats` – Available seats; must be between zero and total seats.
- `price` – Ticket price; cannot be negative and uses two decimal places.
- `organizer_id` – Foreign Key referencing `users(id)`.
- `created_at` – Automatically populated creation timestamp.
- `updated_at` – Automatically populated and refreshed update timestamp.

Each event belongs to one organizer.

### 3. Bookings Table

The `bookings` table stores ticket booking information and connects users with events.

**Attributes:**

- `id` – Primary Key, auto-generated.
- `event_id` – Foreign Key referencing `events(id)`.
- `attendee_id` – Foreign Key referencing `users(id)`.
- `tickets_booked` – Number of tickets; must be at least one.
- `total_price` – Total booking price; cannot be negative and uses two decimal places.
- `status` – Booking status (`confirmed` or `cancelled`), default `confirmed`.
- `created_at` – Automatically populated creation timestamp.
- `updated_at` – Automatically populated and refreshed update timestamp.

A user can book the same event more than once. Each booking is stored as a separate record.

---

## Table Relationships

| Relationship | Forward | Reverse | Meaning |
|---|---|---|---|
| Users → Events | 1:N | N:1 | One organizer can organize multiple events. Each event belongs to one organizer. |
| Users → Bookings | 1:N | N:1 | One user can make multiple bookings. Each booking belongs to one user. |
| Events → Bookings | 1:N | N:1 | One event can receive multiple bookings. Each booking belongs to one event. |
| Users ↔ Events | M:N | M:N | Users can book multiple events, and events can be booked by multiple users. The bookings table connects them. |

---

## ER Diagram

The ER diagram shows the three database tables, their attributes, Primary Keys, Foreign Keys, and relationships.

[View EventHive ER Diagram](https://drawsql.app/teams/fatima-khatun/diagrams/eventhive-database-design)

---

## queries.sql Explanation

The `queries.sql` file contains the four required PostgreSQL queries in the specified order.

### Query 1: Booking History – INNER JOIN

**Requirement:**

Show every booking with the attendee's name and event details, including cancelled bookings.

**Explanation:**

The query uses `INNER JOIN` to connect the `bookings`, `users`, and `events` tables.

It retrieves the booking ID, attendee name, event ID, event title, number of tickets, total price, and booking status.

Both confirmed and cancelled bookings are included because the query does not filter by booking status.

The results are sorted by `booking_id` in ascending order.

### Query 2: Events Without Booking History – NOT EXISTS

**Requirement:**

Find events that have never received any booking.

**Explanation:**

The query uses `NOT EXISTS` to check whether an event has any matching record in the `bookings` table.

It returns only events that have no booking records at all.

An event with only cancelled bookings is not included because it still has booking history.

The results are sorted by event ID in ascending order.

### Query 3: Available Tech Events – WHERE

**Requirement:**

Find available technology events that have at least one available seat and start on or after February 1, 2027, at 09:00 AM (UTC+06).

**Explanation:**

The query uses the `WHERE` clause with multiple conditions connected by `AND`.

It filters events where the category is `tech`, `available_seats` is at least 1, and the event date is on or after:

`TIMESTAMPTZ '2027-02-01 09:00:00+06'`

The results are sorted by event date and then event ID, both in ascending order.

### Query 4: Ticket Sales and Revenue – GROUP BY and HAVING

**Requirement:**

Find events with more than two confirmed bookings and calculate their confirmed bookings, tickets sold, and revenue.

**Explanation:**

The query uses `WHERE` to include only confirmed bookings before grouping.

`GROUP BY` groups booking records by event ID and title. Grouping by event ID keeps events with the same title separate.

The aggregate functions are used as follows:

- `COUNT` calculates the number of confirmed bookings.
- `SUM` calculates the total number of tickets sold.
- `SUM` also calculates the total revenue from confirmed bookings.

The `HAVING` clause filters the grouped results and keeps only events with more than two confirmed bookings.

Finally, the results are sorted by revenue in descending order and event ID in ascending order.

---

## Key Features

- Three-table relational database design.
- Primary Keys and Foreign Keys.
- Unique and CHECK constraints.
- Automatic timestamps and update triggers.
- Booking and cancellation seat management.
- Booking history preservation.
- Price snapshot at booking time.
- SQL queries using `INNER JOIN`, `NOT EXISTS`, `WHERE`, `GROUP BY`, `HAVING`, `COUNT`, and `SUM`.
- Confirmed booking-based ticket sales and revenue reports.

---

## Tools Used

- **PostgreSQL** – Database management system.
- **Beekeeper Studio** – Writing and testing SQL queries.
- **DrawSQL** – Designing the ER diagram.
- **GitHub** – Project documentation and SQL query submission.

---

## Project Files

- `README.md` – Project documentation.
- `queries.sql` – Four required SQL queries.
- ER Diagram – Visual representation of the database design.

---

## Viva Video

**Viva Video Submission:** 
1. Google Drive link :https://drive.google.com/file/d/1lHAZ6Eui4nQAX2rADLT2ExjlmWGLhvnb/view?usp=sharing
2. Google Drive link :https://drive.google.com/file/d/1Ajkl63sxIhJuX_U5vgUOUC7WJuoAVVkN/view?usp=sharing
3. Google Drive link :https://drive.google.com/file/d/1PGcwTiRmkljkP-vz8jODzAuJGuAfiRBO/view?usp=sharing
4. Google Drive link :https://drive.google.com/file/d/16E7YZgv3pF27jP0_rI48oNNHDXF6Nyg2/view?usp=sharing

---

## Conclusion

EventHive demonstrates how a relational database can manage users, events, and ticket bookings using PostgreSQL.

Through this project, I practised database design, relationships, constraints, booking rules, and SQL queries for retrieving meaningful information about booking history, event availability, ticket sales, and revenue.