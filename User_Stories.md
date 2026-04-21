# Smart Clinic Management System - User Stories

## Role 1: Admin
**Permissions:** Full access to manage system resources (Users, Doctors, Clinics). Restrictions: Cannot access detailed medical history or add clinical prescriptions.

1. **User Story**: As an Admin, I want to manage (create, read, update, delete) doctor and patient records, so that I can maintain accuracy in our system.
   - **Acceptance Criteria**: Admin can view a list of all users, edit attributes, and soft-delete inactive accounts.
2. **User Story**: As an Admin, I want to oversee all clinic appointments, so that I can monitor daily operations and resolve scheduling conflicts.
   - **Acceptance Criteria**: Admin sees a comprehensive dashboard of all daily, weekly, and monthly appointments.

## Role 2: Doctor
**Permissions:** Access to assigned appointments, their own profile, and patient medical records. Restrictions: Cannot modify the accounts of other doctors or general clinical operations.

1. **User Story**: As a Doctor, I want to view my daily schedule and upcoming appointments, so that I can manage my time effectively.
   - **Acceptance Criteria**: Doctor has a dedicated view showing only appointments booked with them.
2. **User Story**: As a Doctor, I want to view and update patient medical histories and add prescriptions, so that I can provide proper clinical care.
   - **Acceptance Criteria**: Doctor can retrieve history for any patient assigned to them and save unstructured prescription data.

## Role 3: Patient
**Permissions:** Access to their own profile, booking appointments, and viewing their medical history. Restrictions: Cannot view other patients' information, nor change doctor availability.

1. **User Story**: As a Patient, I want to view available doctors and book an appointment, so that I can schedule visits conveniently online.
   - **Acceptance Criteria**: Patient can filter doctors by specialization and select available time slots to confirm an appointment.
2. **User Story**: As a Patient, I want to securely view my past medical records and prescriptions, so that I stay informed about my health.
   - **Acceptance Criteria**: Patient can view only their own medical history. System strictly enforces authorization using JWT.
