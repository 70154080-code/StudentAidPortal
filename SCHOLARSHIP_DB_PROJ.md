# Scholarship Management System — Database Project

## Overview
This project implements a relational database for a Scholarship Management Portal. It manages students, providers (organizations offering scholarships), scholarships, eligibility criteria, applications, supporting documents, disbursements, admins, notifications, and audit logs.

## Tables

### student
Stores registered student accounts and academic/financial profile data used for eligibility matching.
- `student_id` (PK), `full_name`, `email`, `password`, `date_of_birth`, `gender`, `phone_number`, `address`, `gpa`, `field_of_study`, `income_level`, `enrollment_status`

### provider
Organizations that post scholarships (e.g., HEC, PEF, LUMS).
- `provider_id` (PK), `org_name`, `email`, `phone`, `website`, `is_verified`, `registered_on`

### scholarship
Scholarships posted by providers.
- `scholarship_id` (PK), `provider_id` (FK → provider), `title`, `description`, `amount`, `available_seats`, `deadline`, `scholarship_type`, `status`, `posted_date`

### eligibility_criteria
Eligibility rules tied to a specific scholarship.
- `criteria_id` (PK), `scholarship_id` (FK → scholarship), `min_gpa`, `max_income`, `required_field`, `nationality`, `min_age`, `max_age`

### application
A student's application to a scholarship.
- `app_id` (PK), `student_id` (FK → student), `scholarship_id` (FK → scholarship), `status`, `submitted_at`, `remarks`, `reviewed_at`

### document
Supporting documents uploaded for an application.
- `doc_id` (PK), `app_id` (FK → application), `doc_type`, `file_path`, `uploaded_at`

### disbursement
Payment records for approved applications.
- `disbursement_id` (PK), `app_id` (FK → application), `amount`, `disbursement_date`, `payment_method`, `status`

### admin
Portal administrators.
- `admin_id` (PK), `full_name`, `email`, `password`, `role`

### notification
System notifications sent to users (students/admins).
- `notif_id` (PK), `user_id`, `message`, `is_read`, `created_at`

### audit_log
Tracks admin actions performed on the system.
- `log_id` (PK), `performed_by` (FK → admin), `action`, `table_name`, `timestamp`

## Sample Data
The script seeds:
- 4 students
- 3 providers (HEC Pakistan, Punjab Education Foundation, LUMS Endowment)
- 3 scholarships with eligibility criteria
- 4 applications (approved, pending, rejected, pending)
- 3 documents, 1 disbursement, 1 admin, 3 notifications, 2 audit log entries

## Join Query Examples

| Join Type | Purpose |
|---|---|
| **INNER JOIN** | Lists applications with student name and scholarship title — only matching rows. |
| **LEFT JOIN** | Lists all students and any applications they've made (including students with none). |
| **RIGHT JOIN** | Lists all scholarships and any applications received (including scholarships with none). |
| **FULL OUTER JOIN** (via `UNION` of LEFT/RIGHT) | Combines all students and all scholarships regardless of whether a matching application exists. |
| **SELF JOIN** | Finds pairs of students who share the same address/city. |
| **EQUI JOIN** | Joins scholarships with their providers on `provider_id`. |
| **NON-EQUI JOIN** | Matches students to scholarships they qualify for based on GPA (≥) and income (≤) conditions from `eligibility_criteria`. |

