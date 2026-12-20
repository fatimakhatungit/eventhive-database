# EventHive – Database Design & SQL Queries

## About the Project

EventHive is a simple event booking database built with PostgreSQL. The main goal of this project is to organize users, events, and ticket bookings in a structured way.

While working on this assignment, I designed the database, created relationships between the tables, and wrote SQL queries to retrieve useful information about bookings, available events, ticket sales, and revenue.

## Database Structure

The database has three main tables:

### 1. Users

The `users` table stores user information, including their name, email, password, and role.

A user can have either an `attendee` or an `organizer` role.

### 2. Events

The `events` table stores event details such as title, description, category, date, location, total seats, available seats, ticket price, and organizer information.

Each event is connected to the user who organizes it.

### 3. Bookings

The `bookings` table keeps track of ticket bookings. It stores the event, the user who made the booking, the number of tickets, total price, and booking status.

A booking can be either `confirmed` or `cancelled`.

## Table Relationships

The database has the following relationships:

- **Users → Events:** One user (organizer) can organize multiple events, but each event belongs to exactly one organizer.
2. **Events Without Booking History:** Finds events that have never had any booking, including events with no booking records at all. Events with only cancelled bookings are not included.
- **Events → Bookings:** One event can have multiple bookings, but each booking is linked to one event.

The `bookings` table connects users and events through foreign keys.

## Business Rules

Some important rules were considered while designing the database:

- Every table has its own primary key.
- Each user's email address must be unique.
- Event capacity must be greater than zero.
- Available seats cannot exceed total seats or go below zero.
- Ticket prices cannot be negative.
- A booking must contain at least one ticket.
- Both attendees and organizers can book events.
- An organizer cannot book their own event.
- Confirmed bookings reduce available seats.
- Cancelling a booking restores the available seats.
- Cancelled bookings remain in the database as booking history.
- Only confirmed bookings are included in ticket sales and revenue calculations.
- The `updated_at` field is automatically updated when a record changes.

## SQL Queries

The `queries.sql` file contains four SQL queries required for this assignment:

1. **Booking History:** Shows all bookings with attendee and event details, including cancelled bookings.
2. **Events Without Booking History:** Finds events that have never received any booking.
3. **Available Tech Events:** Finds available technology events based on category, seat availability, and event date.
4. **Ticket Sales and Revenue:** Calculates confirmed bookings, total tickets sold, and revenue for events with more than two confirmed bookings.

## Tools Used

- PostgreSQL – Database management
- Beekeeper Studio – Writing and testing SQL queries
- DrawSQL – Designing the ER diagram

## Project Files

- `README.md` – Project documentation
- `queries.sql` – Required SQL queries
- ER Diagram – Database structure and relationships

---

## ER Diagram

The ER diagram shows the database structure, including tables, primary keys, foreign keys, and relationships.

[View EventHive ER Diagram](https://drawsql.app/teams/fatima-khatun/diagrams/eventhive-database-design)