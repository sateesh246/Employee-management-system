# Employee Management System

A modern, user-friendly web application for managing employee records built with Java EE, JSP, Servlets, and MySQL.

## 🚀 Live Demo

**GitHub Repository:** [https://github.com/sateesh246/Employee-management-system](https://github.com/sateesh246/Employee-management-system)

## 👨‍💻 Developer

**Name:** Sateesh Velaga  
**Email:** velaga.sateesh1@gmail.com

## 📋 Table of Contents

- [Features](#features)
- [Technologies Used](#technologies-used)
- [Prerequisites](#prerequisites)
- [Installation & Setup](#installation--setup)
- [Database Configuration](#database-configuration)
- [Running the Application](#running-the-application)
- [How It Works](#how-it-works)
- [Project Structure](#project-structure)
- [Screenshots](#screenshots)
- [Contributing](#contributing)
- [License](#license)

## ✨ Features

- **User Authentication**: Secure login and registration system
- **Employee Management**: Complete CRUD operations for employee records
- **Modern UI/UX**: Responsive design with Bootstrap 5 and Font Awesome icons
- **Real-time Validation**: Client-side form validation with visual feedback
- **Dashboard Analytics**: Employee statistics and overview
- **Professional Design**: Clean, modern interface with gradient themes
- **Mobile Responsive**: Works seamlessly on all devices

## 🛠️ Technologies Used

### Backend
- **Java EE** - Enterprise Java platform
- **JSP (JavaServer Pages)** - Dynamic web page generation
- **Servlets** - HTTP request handling
- **JDBC** - Database connectivity
- **MySQL** - Relational database management

### Frontend
- **HTML5** - Markup language
- **CSS3** - Styling with modern features
- **Bootstrap 5** - Responsive CSS framework
- **Font Awesome** - Icon library
- **JavaScript** - Client-side scripting

### Server & Tools
- **Apache Tomcat** - Web server and servlet container
- **Eclipse IDE** - Development environment
- **Maven** - Project management (optional)

## 📋 Prerequisites

Before running this application, make sure you have the following installed:

1. **Java Development Kit (JDK) 8 or higher**
   ```bash
   java -version
   ```

2. **Apache Tomcat Server 9.0 or higher**
   - Download from: [https://tomcat.apache.org/](https://tomcat.apache.org/)

3. **MySQL Server 8.0 or higher**
   - Download from: [https://dev.mysql.com/downloads/](https://dev.mysql.com/downloads/)

4. **Eclipse IDE for Enterprise Java Developers** (Recommended)
   - Download from: [https://www.eclipse.org/downloads/](https://www.eclipse.org/downloads/)

## 🔧 Installation & Setup

### 1. Clone the Repository

```bash
git clone https://github.com/sateesh246/Employee-management-system.git
cd Employee-management-system
```

### 2. Import Project in Eclipse

1. Open Eclipse IDE
2. Go to `File` → `Import` → `Existing Projects into Workspace`
3. Select the cloned project directory
4. Click `Finish`

### 3. Configure Build Path

1. Right-click on project → `Properties`
2. Go to `Java Build Path` → `Libraries`
3. Add the following JAR files:
   - MySQL Connector JAR (already included in `WEB-INF/lib/`)
   - Servlet API JAR (provided by Tomcat)

## 🗄️ Database Configuration

### 1. Create MySQL Database

```sql
-- Connect to MySQL as root user
mysql -u root -p

-- Create database
CREATE DATABASE employee_management;

-- Use the database
USE employee_management;

-- Create users table
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create employees table
CREATE TABLE employees (
    emp_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    age INT NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20) NOT NULL,
    salary DECIMAL(10,2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Insert sample data (optional)
INSERT INTO employees (name, age, email, phone_number, salary) VALUES
('John Doe', 28, 'john.doe@company.com', '1234567890', 75000.00),
('Jane Smith', 32, 'jane.smith@company.com', '0987654321', 85000.00),
('Mike Johnson', 25, 'mike.johnson@company.com', '5555555555', 65000.00);
```

### 2. Update Database Connection

Edit the database connection details in `src/main/java/com/flm/utils/DBConnection.java`:

```java
private static final String URL = "jdbc:mysql://localhost:3306/employee_management";
private static final String USERNAME = "your_mysql_username";
private static final String PASSWORD = "your_mysql_password";
```

## 🚀 Running the Application

### 1. Configure Tomcat Server in Eclipse

1. Go to `Window` → `Preferences` → `Server` → `Runtime Environments`
2. Click `Add` → Select `Apache Tomcat v9.0`
3. Browse to your Tomcat installation directory
4. Click `Finish`

### 2. Deploy the Application

1. Right-click on the project → `Run As` → `Run on Server`
2. Select your configured Tomcat server
3. Click `Finish`

### 3. Access the Application

Open your web browser and navigate to:
```
http://localhost:8080/Employee-management-system/
```

**Default Port:** 8080 (Tomcat default)  
**Context Path:** `/Employee-management-system/`

## 🔄 How It Works

### Application Flow

1. **Landing Page** (`index.html`)
   - User sees the login form
   - Option to navigate to signup page
   - Modern, professional design with company branding

2. **User Registration** (`signup.jsp`)
   - New users can create accounts
   - Password strength validation
   - Email format validation
   - Terms and conditions acceptance

3. **User Authentication** (`LoginServlet.java`)
   - Validates user credentials against database
   - Creates user session upon successful login
   - Redirects to employee dashboard

4. **Employee Dashboard** (`employees.jsp`)
   - Displays all employees in a modern table format
   - Shows statistics (total employees, average salary)
   - Provides options to add, update, or delete employees
   - Responsive design with search and filter capabilities

5. **Employee Operations**
   - **Add Employee** (`addEmployee.jsp` → `AddEmployee.java`)
   - **Update Employee** (`updateEmp.jsp` → `UpdateServlet.java`)
   - **Delete Employee** (`DeleteServlet.java`)

### Architecture Pattern

The application follows the **MVC (Model-View-Controller)** pattern:

- **Model**: Employee and User POJOs, DAO classes
- **View**: JSP pages with modern UI components
- **Controller**: Servlet classes handling HTTP requests

### Database Operations

- **Connection Management**: Singleton pattern for database connections
- **CRUD Operations**: Complete Create, Read, Update, Delete functionality
- **Data Validation**: Both client-side and server-side validation
- **Error Handling**: Proper exception handling and user feedback

## 📁 Project Structure

```
Employee-management-system/
├── src/
│   └── main/
│       ├── java/
│       │   └── com/
│       │       └── flm/
│       │           ├── dao/
│       │           │   ├── EmployeeDao.java
│       │           │   └── UserDao.java
│       │           ├── model/
│       │           │   ├── Employee.java
│       │           │   └── User.java
│       │           ├── servlet/
│       │           │   ├── AddEmployee.java
│       │           │   ├── DeleteServlet.java
│       │           │   ├── EmployeeServlet.java
│       │           │   ├── LoginServlet.java
│       │           │   ├── SignupServlet.java
│       │           │   └── UpdateServlet.java
│       │           └── utils/
│       │               ├── Constants.java
│       │               └── DBConnection.java
│       └── webapp/
│           ├── WEB-INF/
│           │   ├── lib/
│           │   │   └── mysql-connector-java-8.0.28.jar
│           │   └── web.xml
│           ├── addEmployee.jsp
│           ├── employees.jsp
│           ├── index.html
│           ├── signup.jsp
│           └── updateEmp.jsp
├── .classpath
├── .project
├── .settings/
└── README.md
```

## 🎨 UI Features

### Modern Design Elements
- **Gradient Backgrounds**: Professional color schemes
- **Card-based Layout**: Clean, organized content presentation
- **Responsive Tables**: Mobile-friendly data display
- **Interactive Forms**: Real-time validation and feedback
- **Icon Integration**: Font Awesome icons for better UX
- **Animation Effects**: Smooth transitions and hover effects

### User Experience Enhancements
- **Form Validation**: Immediate feedback on input errors
- **Confirmation Dialogs**: Prevent accidental data deletion
- **Loading States**: Visual feedback during operations
- **Empty States**: Helpful messages when no data exists
- **Navigation**: Intuitive breadcrumbs and back buttons

## 🔧 Troubleshooting

### Common Issues

1. **Database Connection Error**
   - Verify MySQL server is running
   - Check database credentials in `DBConnection.java`
   - Ensure database and tables exist

2. **Tomcat Server Issues**
   - Check if port 8080 is available
   - Verify Tomcat installation path
   - Clean and rebuild the project

3. **ClassNotFoundException**
   - Ensure MySQL connector JAR is in `WEB-INF/lib/`
   - Refresh and clean the project

4. **JSP Compilation Errors**
   - Check for syntax errors in JSP files
   - Verify all imports are correct

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 📞 Contact

**Sateesh Velaga**  
📧 Email: velaga.sateesh1@gmail.com  
🔗 GitHub: [https://github.com/sateesh246](https://github.com/sateesh246)  
🌐 Repository: [https://github.com/sateesh246/Employee-management-system](https://github.com/sateesh246/Employee-management-system)

---

⭐ **If you found this project helpful, please give it a star!** ⭐