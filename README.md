# JSP CRUD Application

A simple **Student Management System** built using **JSP, JDBC, MySQL, and Apache Tomcat**. This project demonstrates the basic CRUD (Create, Read, Update, Delete) operations using Java web technologies.

## Features

* Add a new student
* View all students
* Update student details
* Delete a student
* Responsive user interface using Bootstrap 5
* MySQL database connectivity using JDBC

## Technologies Used

* Java
* JSP (JavaServer Pages)
* JDBC (Java Database Connectivity)
* MySQL
* Apache Tomcat
* Bootstrap 5
* HTML5 & CSS3

## Project Structure

```text
JSP-CRUD/
│
├── index.jsp          # Home page
├── add.jsp            # Add new student
├── userlist.jsp       # Display all students
├── edit.jsp           # Update student details
├── delete.jsp         # Delete student
├── Db.jsp             # Database connection
├── nav.jsp            # Navigation bar
├── footer.jsp         # Footer
├── link.jsp           # Bootstrap CSS & JS
└── WEB-INF/
```

## Database

Create a MySQL database.

```sql
CREATE DATABASE studentdb;
```

Create the `students` table.

```sql
CREATE TABLE students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100),
    course VARCHAR(100)
);
```

Update the database connection details in `Db.jsp`.

```java
String url = "jdbc:mysql://localhost:3306/studentdb";
String username = "root";
String password = "your_password";
```

## How to Run

1. Clone this repository.
2. Open the project in NetBeans.
3. Create the MySQL database and table.
4. Update the database credentials in `Db.jsp`.
5. Add the project to Apache Tomcat.
6. Run the project.
7. Open your browser and visit:

```
http://localhost:8080/JSP-CRUD/
```

## CRUD Operations

* **Create** – Add a new student.
* **Read** – Display all students.
* **Update** – Modify existing student information.
* **Delete** – Remove a student from the database.

## Screenshots

Add screenshots of:

* Home Page
* Add Student
* Student List
* Update Student
* Delete Confirmation

## Future Improvements

* User Authentication (Login & Registration)
* Form Validation
* Search Students
* Pagination
* REST API Integration
* MVC Architecture using Servlets
* Spring Boot Migration

## Author

**Shubham**

## License

This project is created for learning and educational purposes.
