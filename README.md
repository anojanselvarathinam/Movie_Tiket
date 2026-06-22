# Movie Ticket Booking System

A web-based Movie Ticket Booking System developed using Java, JSP, Servlets, Maven, and MySQL. This application allows users to browse movies, book tickets, manage profiles, and provides an admin panel to manage the entire system.

---

## Features

### User
- User Registration
- User Login & Logout
- Profile Management
- Browse Movies
- Book Movie Tickets
- View Booking History
- Contact Form

### Admin
- Admin Login
- Dashboard
- Manage Movies
- Manage Users
- View Bookings
- Manage Contact Messages
- Secure Admin Authentication

---

## Technologies Used

- Java
- JSP (Java Server Pages)
- Jakarta Servlet
- Maven
- MySQL
- HTML5
- CSS3
- JavaScript
- Bootstrap

---

## Project Structure

```
Movie_Tiket
│
├── src/
│   ├── main/
│   │   ├── java/
│   │   ├── webapp/
│   │   └── resources/
│
├── pom.xml
└── README.md
```

---

## Prerequisites

Before running this project, install:

- JDK 24 (or compatible version)
- Apache Tomcat 10+
- MySQL Server
- IntelliJ IDEA / Eclipse
- Maven

---

## Database Setup

1. Create a MySQL database.
2. Import the SQL file (if available).
3. Update the database connection details in the project.

Example:

```java
URL = jdbc:mysql://localhost:3306/movie_ticket
Username = root
Password = your_password
```

---

## How to Run

1. Clone the repository

```bash
git clone https://github.com/yourusername/Movie_Tiket.git
```

2. Open the project in IntelliJ IDEA or Eclipse.

3. Configure Apache Tomcat.

4. Update MySQL database configuration.

5. Build the project using Maven.

```bash
mvn clean install
```

6. Deploy the generated WAR file to Tomcat.

7. Open your browser

```
http://localhost:8080/Movie_Tiket
```

---

## Screenshots

Add screenshots here.

Example:

```
screenshots/
    home.png
    login.png
    admin-dashboard.png
    booking.png
```

---

## Future Improvements

- Online Payment Integration
- Email Notifications
- QR Code Ticket
- Seat Selection
- Movie Reviews & Ratings
- Mobile Responsive UI

---

## Developer

**Thinam Selvara**

GitHub: https://github.com/yourusername

---

## License

This project is created for educational purposes.