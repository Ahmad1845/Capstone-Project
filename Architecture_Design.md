# Smart Clinic Management System - Architecture Design Document

## 1. System Overview
The Smart Clinic Management System is an online portal aimed at empowering doctors and patients to seamlessly manage schedules and health information.

## 2. Technical Architecture

### 2.1. Frontend Architecture
- **Technologies**: HTML, CSS, JavaScript using MVC architecture.
- **Components**: Admin dashboards, Login pages, Data lists (for patients, doctors, appointments).
- **Communication**: Communicates with the backend using RESTful APIs, securing routes with JWT (JSON Web Tokens).

### 2.2. Backend Architecture
- **Technologies**: Java, Spring Boot, Spring Data JPA, Spring Security.
- **Microservices Structure**:
  - **User Management Service**: Handles Admin, Doctor, and Patient registration, login, and profile management.
  - **Appointment Scheduling Service**: Manages booking, updating, and cancelling of medical appointments.
  - **Medical Records Service**: Handles clinical data such as patient history and prescriptions.

### 2.3. Database Architecture
- **Relational Database (MySQL)**: 
  - Handles strictly structured data requiring ACID compliance.
  - Stores entities: Users (Admin, Doctor, Patient), Appointments.
  - Integrated via Spring Data JPA with entity relationships and validations.
- **Document-based Database (MongoDB)**:
  - Handles flexible, unstructured data.
  - Stores entities: Prescriptions, complex medical histories, doctor notes.

### 2.4. Containerization & Deployment
- **Docker**: The frontend, backend, and databases will be containerized.
- **CI/CD Pipeline**: GitHub Actions will automatically run CI workflows to perform linting, unit testing, and security scanning on each commit.
