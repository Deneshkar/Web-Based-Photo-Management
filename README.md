# eMotions Photo Management System

`eMotions` is a Spring Boot web application for managing the full event photography workflow: user registration, event browsing, bookings, photographer assignment, album creation, photo uploads, payments, feedback, and admin operations.

The project uses Spring MVC with JSP views, Spring Data JPA, and MySQL. It is organized as a server-rendered monolith intended for local development and academic or team project use.

## Features

- User registration and login with session-based authentication
- Role-aware flows for `ADMIN`, `CLIENT`, and `PHOTOGRAPHER`
- Event management for administrators
- Booking creation by clients and photographer assignment
- Automatic album creation when a booking is created
- Photo upload from local files or image URLs
- Album and gallery views scoped by user role
- Payment creation, invoice viewing, and admin payment management
- Feedback and reviews per event
- User profile management
- Uploaded image serving from the local `uploads/photos` directory

## Tech Stack

- Java 21
- Spring Boot 3.5.6
- Spring MVC
- Spring Data JPA / Hibernate
- JSP + JSTL
- MySQL
- Maven Wrapper

## Project Structure

```text
photo_management/
+-- src/main/java/com/webProject/photo_management/
|   +-- config/
|   +-- controller/
|   +-- dto/
|   +-- exception/
|   +-- model/
|   +-- repository/
|   `-- service/
+-- src/main/resources/
|   +-- application.properties
|   `-- db/
+-- src/main/webapp/WEB-INF/views/
+-- uploads/photos/
+-- database.sql
+-- database_update.sql
`-- pom.xml
```

## Main Modules

### Authentication and Users

- User sign-up and sign-in are available under `/auth`
- The application stores the authenticated user in the `AUTH_USER` session attribute
- Passwords are hashed in the application before persistence
- New public registrations are created as `CLIENT` accounts

### Events and Bookings

- Admins manage events under `/admin/events`
- Clients can create bookings under `/bookings/create`
- Bookings can optionally be assigned to photographers
- Creating a booking automatically attempts to create a linked photo album

### Albums and Photos

- Albums are available under `/albums`
- Photos are available under `/photos`
- Admins also have a dedicated management area under `/admin/photos`
- Uploaded files are stored on disk in `uploads/photos/`
- Uploaded files are served through `/uploads/photos/**`

### Payments

- Payment flows live under `/payments`
- Clients can create or pay for booking-linked payments
- Admins can manage payment records and view payment statistics
- Invoices are generated with timestamp-based invoice numbers

### Feedback

- Feedback routes live under `/feedback`
- Clients can add one review per event
- Admins can review and delete feedback from `/admin/feedback`
- Additional implementation notes exist in `FEEDBACK_MODULE_README.md`

## Prerequisites

Before running the project locally, install:

- Java 21
- MySQL 8.x
- Git

The repository already includes the Maven Wrapper, so a separate Maven installation is optional.

## Local Setup

### 1. Clone the repository

```powershell
git clone https://github.com/Deneshkar/Web-Based-Photo-Management.git
cd Web-Based-Photo-Management
```

### 2. Create the database

Run the base schema script in MySQL:

```sql
SOURCE database.sql;
```

Optional:

- `database_update.sql` contains extra migration and sample data statements related to the booking-album-photo workflow
- Review `database_update.sql` before running it; it includes cleanup and sample inserts intended for migration/testing scenarios
- `src/main/resources/db/` contains module-level SQL reference files

### 3. Configure the datasource

The current default datasource in [application.properties](./src/main/resources/application.properties) is:

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/project_database?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true&useInformationSchema=true
spring.datasource.username=Your Username
spring.datasource.password=Your Password
```

Update these values before running if your local MySQL setup is different.

### 4. Start the application

On Windows:

```powershell
.\mvnw.cmd spring-boot:run
```

On macOS or Linux:

```bash
./mvnw spring-boot:run
```

The application starts on:

- `http://localhost:8080/`

## Default Access Points

### Public and user routes

- Home: `http://localhost:8080/`
- Register: `http://localhost:8080/auth/register`
- Login: `http://localhost:8080/auth/login`

### Admin routes

- Admin login: `http://localhost:8080/admin/login`
- Admin dashboard: `http://localhost:8080/admin/dashboard`

Current admin login behavior:

- Username: `admin`
- Password: `admin123`

On successful login, the application creates or reuses an admin user with the email `admin@emotions.com`.

## Important Notes

- Authentication is custom and session-based; Spring Security is not currently configured
- The datasource credentials are stored in `application.properties` by default
- Uploaded files are stored locally, so the `uploads/` directory should exist and remain writable
- The `target/` directory contains build output and is not part of the application source
- Some controllers and views indicate the project is still under active development, so expect implementation rough edges

## Useful Commands

Run tests:

```powershell
.\mvnw.cmd test
```

Build the project:

```powershell
.\mvnw.cmd clean package
```

## Repository Notes

- Spring Boot starter-generated documentation is still available in `HELP.md`
- Feedback-specific implementation documentation is in `FEEDBACK_MODULE_README.md`

## License

No license file is currently included in this repository.
