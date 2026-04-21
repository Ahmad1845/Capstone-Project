# Database Schema Design

## 1. Relational Database (MySQL)
The structural data requiring strong consistency, relationships, and transactional integrity will be stored in MySQL.

### Table: Users
- `id` (Long, PK, Auto Increment)
- `email` (String, Unique, Not Null)
- `password` (String, Not Null) - Stores hashed password
- `role` (Enum/String: ADMIN, DOCTOR, PATIENT)
- `first_name` (String, Not Null)
- `last_name` (String, Not Null)
- `phone` (String, Nullable)

### Table: Appointments
- `id` (Long, PK, Auto Increment)
- `patient_id` (Long, FK to Users.id, Not Null)
- `doctor_id` (Long, FK to Users.id, Not Null)
- `appointment_date` (DateTime, Not Null)
- `status` (Enum/String: SCHEDULED, COMPLETED, CANCELLED)
- `notes` (String, Nullable)

---

## 2. Document Database (MongoDB)
Data that is flexible, highly variable, and unstructured will be stored in MongoDB.

### Collection: Prescriptions
- `_id` (ObjectId, PK)
- `patientId` (Long, ref to MySQL Users.id)
- `doctorId` (Long, ref to MySQL Users.id)
- `appointmentId` (Long, ref to MySQL Appointments.id)
- `dateIssued` (Date)
- `medications` (Array of Objects)
  - `name` (String)
  - `dosage` (String)
  - `frequency` (String)
- `doctorNotes` (Text)
