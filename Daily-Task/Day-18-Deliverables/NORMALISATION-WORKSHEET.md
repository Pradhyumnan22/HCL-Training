# Day 18 Normalisation Worksheet

## Source flat relation: `college_registrations`

| registration_id | student_name | student_email | course_ids | course_names | faculty_name | faculty_email | fee_paid |
|---:|---|---|---|---|---|---|---:|
| 1001 | Asha Rao | asha@example.com | C101,C102 | Java,SQL | Dr Kumar | kumar@example.com | 12000 |

The repeating course columns violate 1NF because `course_ids`, `course_names`, and the registration facts contain multiple values in one row.

## 1NF

Make each course registration atomic:

`RegistrationLine(registration_id, student_id, student_name, student_email, course_id, course_name, faculty_id, faculty_name, faculty_email, fee_paid)`

Each row contains one student-course combination. The candidate key is `(registration_id, course_id)`.

## 2NF

Remove partial dependencies on part of the composite key:

- `Registration(registration_id, student_id, fee_paid)`
- `Student(student_id, student_name, student_email)`
- `Course(course_id, course_name, faculty_id)`
- `RegistrationCourse(registration_id, course_id)`

Student data depends only on `student_id`; course data depends only on `course_id`; the registration fee depends only on `registration_id`.

## 3NF

Remove transitive dependencies:

- `Faculty(faculty_id, faculty_name, faculty_email)`
- `Course(course_id, course_name, faculty_id)` references `Faculty` through `faculty_id`.

Now every non-key attribute depends on the key, the whole key, and nothing but the key. Foreign keys enforce the relationships.

## Final 3NF keys

| Table | Primary key | Foreign keys |
|---|---|---|
| Student | `student_id` | — |
| Faculty | `faculty_id` | — |
| Course | `course_id` | `faculty_id → Faculty` |
| Registration | `registration_id` | `student_id → Student` |
| RegistrationCourse | `(registration_id, course_id)` | both parent keys |
