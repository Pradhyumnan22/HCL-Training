# Assignment 5 Schema Diagram

```mermaid
erDiagram
    Student ||--o{ Enrollment : registers
    Course ||--o{ Enrollment : contains

    Student {
        int student_id PK
        varchar student_name
        varchar email UK
        int age
    }
    Course {
        int course_id PK
        varchar course_name UK
        int credits
    }
    Enrollment {
        int enrollment_id PK
        int student_id FK
        int course_id FK
        date enrolled_on
        decimal marks
    }
```

`Enrollment` is the associative table that resolves the many-to-many relationship between students and courses.
