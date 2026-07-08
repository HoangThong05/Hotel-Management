# 🏨 Hotel Management System

A hotel booking and management web application built with **Java (Servlet/JSP)**. It supports hotel and room management, room bookings and payments, entertainment ticket booking, and a built-in customer support system with role-based access for four user types.

---

## 🚀 Features

### Account & Authentication
- Sign up, log in, and log out
- Forgot password → email OTP → reset password flow
- OTP verification for account actions
- Change password, update personal info, and user settings

### Hotels & Rooms
- Browse destinations and search hotels
- View hotel details and room types
- Rate and review hotels
- Manage hotels (create / update / delete) — for Manager/Admin
- Search available rooms — for Staff

### Bookings & Payments
- Create a booking, pay for a booking, and cancel a booking
- View "My Bookings" (customer) and manage all bookings (staff/manager)
- Update booking status and view bookings as staff

### Entertainment & Ticket Booking
- Search and view entertainment / attractions with detail pages
- Rate and review entertainment
- Book tickets, view "My Tickets", and update ticket bookings
- Manage and view ticket bookings (staff/manager)

### Customer Support
- Create support requests and reply within a conversation thread
- Customer and staff replies, request detail and deletion
- Export a support conversation or attached files to **PDF**
- File upload / download

### Administration
- Admin dashboard
- Manage users: search, update status (active/blocked), and delete
- Role-based access control for **Admin**, **Manager**, **Staff**, and **Customer**

---

## 🛠️ Tech Stack

| Layer | Technology |
|-------|-----------|
| Language | Java 8 (Servlet / JSP) |
| Architecture | Front Controller + DAO / DTO pattern, Servlet Filters for authorization |
| Database | Microsoft SQL Server (database name: `HotelBookingDB`) |
| JDBC Driver | `sqljdbc4.jar` |
| Email (OTP) | JavaMail (`javax.mail`, `javax.activation`) over Gmail SMTP |
| PDF Export | OpenPDF `1.3.30` |
| Build Tool | Apache Ant (NetBeans project) |
| Server | Apache Tomcat |
| Front-end | HTML, CSS, JavaScript |

---

## 📁 Project Structure

```
Hotel-Management/
├── data/
│   └── HotelDB.sql          # SQL Server schema + sample data
├── lib/                     # javax.mail, javax.activation, openpdf, sqljdbc4
├── src/
│   ├── conf/
│   └── java/
│       ├── controller/      # Servlets (request handling)
│       ├── filter/          # AuthFilter, AdminFilter, ManagerFilter,
│       │                    #   StaffFilter, CustomerFilter, JspRoleFilter
│       ├── model/           # DAO + DTO classes (data access & transfer)
│       └── utils/           # DbUtils, Email, HashUtil
├── web/
│   ├── *.jsp                # views
│   ├── WEB-INF/web.xml      # servlet & filter mappings
│   └── images/              # hotel, room, destination & entertainment images
├── build.xml                # Ant build script
└── README.md
```

---

## 🗄️ Database

The schema (`data/HotelDB.sql`) contains the following tables:

`Users`, `Customers`, `Staff`, `Destinations`, `Entertainment`, `TicketBookings`, `Hotels`, `Room_types`, `Rooms`, `Bookings`, `Payments`, `Services`, `Booking_Services`, `SupportRequests`, `SupportReplies`.

The `Users` table has a `role` column with the values **ADMIN**, **MANAGER**, **STAFF**, and **CUSTOMER**, which drive the filter-based authorization.

---

## 👥 User Roles

| Role | Capabilities |
|------|-------------|
| **Admin** | Full system administration, dashboard, user management |
| **Manager** | Manage hotels, bookings, entertainment, and ticket bookings |
| **Staff** | View/manage bookings, search available rooms, handle support requests |
| **Customer** | Book rooms & tickets, make payments, write reviews, open support requests |

Access is enforced by Servlet Filters (`AuthFilter` for authenticated routes, and role-specific filters for each area).

---

## 🔐 Security Notes

- Passwords are hashed with **SHA-256** before storage (`utils/HashUtil.java`).
- Database and email credentials are currently **hard-coded** in `utils/DbUtils.java` and `utils/Email.java`. Before publishing or deploying, move these into environment variables or a config file and **rotate any exposed credentials**.

---

## 💻 Getting Started

### 1. Prerequisites
- **JDK 8**
- **NetBeans IDE**
- **Apache Tomcat** (bundled with NetBeans or standalone)
- **Microsoft SQL Server** (with SQL Server authentication enabled on port `1433`)

### 2. Set Up the Database
1. Open **SQL Server Management Studio** (or `sqlcmd`).
2. Run the script `data/HotelDB.sql` to create the `HotelBookingDB` database, tables, and sample data.
3. Open `src/java/utils/DbUtils.java` and update the connection settings to match your environment:
   ```java
   private static final String DB_NAME     = "HotelBookingDB";
   private static final String DB_USER_NAME = "<your_sql_user>";
   private static final String DB_PASSWORD  = "<your_password>";
   // jdbc:sqlserver://localhost:1433;databaseName=HotelBookingDB
   ```

### 3. Configure Email (optional, for OTP)
Update `src/java/utils/Email.java` with your own Gmail address and a Google **App Password** if you want the OTP / password-reset emails to work.

### 4. Run the Project
1. In NetBeans: **File → Open Project** and select the `Hotel-Management` folder.
2. Right-click the project → **Clean and Build**.
3. Right-click the project → **Run** to launch it in the browser via Apache Tomcat.

---

## 📄 License

This project was developed for educational purposes.
