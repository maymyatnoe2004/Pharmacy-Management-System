# Pharmacy Management System

A Java-based pharmacy management project built with Java RMI, JSP, Servlets, MySQL, and Apache Tomcat. The project is organized into three NetBeans projects: `PharmacyCommon`, `PharmacyServer`, and `PharmacyWeb`.

## Project structure

```text
Database/
  database.sql                 # Database schema (no account or sample records)
Pharmacy Management System/
  PharmacyCommon/              # Shared model classes and service interface
  PharmacyServer/              # RMI server and database access
  PharmacyWeb/                 # JSP pages, Servlets, and RMI client
```

## Technologies

- Java
- Java RMI
- JSP and Java Servlets
- MySQL
- Apache Tomcat
- NetBeans Ant projects

## Main features

- Medicine management
- Medicine search and listing
- Sales processing and sales records
- Admin login and logout
- Notices for unavailable medicine searches

## Database setup

1. Create a MySQL database named `pharmacy_db`.
2. Import `Database/database.sql` into that database.
3. Configure the database connection using environment variables:
   - `PHARMACY_DB_USER` (default: `root`)
   - `PHARMACY_DB_PASSWORD` (default: empty)
4. Do not commit real passwords or production database credentials.

The SQL file contains table definitions only. Add your own test records locally after importing it.

## RMI configuration

Set `PHARMACY_RMI_HOST` to the IP address or hostname of the computer running the RMI server. If not set, the project uses `127.0.0.1` for local development. The RMI registry uses port `1099`.

## Build notes

Open the three NetBeans projects from the `Pharmacy Management System` folder. Build `PharmacyCommon` first, then `PharmacyServer`, and then `PharmacyWeb`, because the server and web projects depend on the shared project. Download MySQL Connector/J and place its JAR at `PharmacyServer/lib/mysql-connector-j-26.7.0.jar` (or update the NetBeans project property to match your downloaded filename). Configure Apache Tomcat in NetBeans and ensure the Servlet API is available through the configured server.

The original generated `build/` and `dist/` folders and machine-specific NetBeans private settings were excluded. NetBeans can regenerate build output.

## Security note

This repository is intended as a portfolio/demo project. Use secure password hashing and environment-based secrets before using it with real users or real pharmacy data. Never publish real customer, sales, or account information.
