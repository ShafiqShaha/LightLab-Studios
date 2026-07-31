# 📸 LightLab Production - Photography Booking & User Management System

A web-based Enterprise Photography Booking and Management System built with **Java Servlets**, **JSP**, **Jakarta EE**, and **MySQL**.

---

## 🎯 Purpose
The **LightLab Production** system provides a centralized platform for:
* **Customers**: Browsing photography packages, booking sessions, tracking payment statuses, and viewing booking history.
* **Staff**: Managing assigned photography sessions and schedules.
* **Administrators**: Managing customer accounts, staff assignments, user roles, system packages, payments, and analytical reports.

---

## 🛠️ Problems Solved & Key Improvements
* **Null Value Handling in Admin Dashboard**: Replaced unformatted `null` values with `"No info"` across customer and user management tables.
* **Malaysian Phone Format Validation**: Enforced 10-digit Malaysian phone number validation (`01X-XXXXXXX` / 10 digits starting with `0`) across HTML inputs, JavaScript checks, and Java servlets.
* **Tomcat 11 & Jakarta EE Compatibility**: Refactored servlets to `jakarta.servlet.*` standards to fix 500 server errors on modern Servlet containers.
* **Secure Credential Management**: Decoupled database passwords into `db.properties` / environment variables and added `.gitignore` rules to prevent secret leaks on GitHub.

---

## 🚀 Quickstart & Setup

### 1. Database Configuration
1. Import `testdb.sql` into MySQL Server.
2. Copy `src/main/resources/db.properties.example` to `src/main/resources/db.properties`:
   ```properties
   db.url=jdbc:mysql://localhost:3306/lightlab_db?useSSL=false&serverTimezone=UTC
   db.user=root
   db.password=YOUR_LOCAL_MYSQL_PASSWORD
   ```

### 2. Build & Deploy
```bash
# Build WAR package with Maven
mvn clean package

# Deploy target/lightlab.war to Tomcat webapps directory
```

---

## 🧰 Tech Stack
* **Backend**: Java 17+, Jakarta Servlets, JDBC
* **Frontend**: HTML5, CSS3, JavaScript, JSP, Feather Icons
* **Database**: MySQL Server
* **Build Tool**: Apache Maven
* **Web Server**: Apache Tomcat 10+ / 11.0+
