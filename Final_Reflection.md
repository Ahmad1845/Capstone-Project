# Smart Clinic Management System - Final Report and Reflection

## 1. Project Overview
The **Smart Clinic Management System** is a robust out-patient portal designed to streamline medical appointments, histories, and staff operations. This repository marks the successful completion of the Capstone Project.

## 2. Technical Stack and Architecture
- **Frontend**: Vanilla Web Stack (HTML5, CSS3, JavaScript) deployed via **Nginx**, featuring a premium Glassmorphism layout and JWT integration.
- **Backend**: **Java 17 / Spring Boot 3.x** microservices architecture relying on stateless Spring Security (JWT).
- **Relational Data**: **MySQL** stores ACID-compliant entities (Users, Doctors, Patients, Appointments).
- **Unstructured Data**: **MongoDB** manages flexible data such as Prescriptions and Doctor Notes.
- **DevOps**: Complete **Docker Compose** orchestration linking all 4 modules (React, Boot, SQL, Mongo). Continuous Integration is tested via **GitHub Actions**.

## 3. Operations Guide
To start the entire application suite locally:
1. Make sure Docker Desktop is started.
2. In the root directory, run:
   ```bash
   docker-compose up --build -d
   ```
3. Visit the frontend at `http://localhost:80`.
4. Backend API will run at `http://localhost:8080`.

## 4. Final Reflection
Throughout this Capstone, I have successfully mapped real-world user stories to system dependencies. Moving from architecture design, to configuring JPA schemas in MySQL and document structures in NoSQL, and eventually wrapping the RESTful endpoints into a seamless CI pipeline taught me vital full-stack production skills. Secure token architectures (JWT) and Dockerizing microservices were the highlights of this accomplishment!
