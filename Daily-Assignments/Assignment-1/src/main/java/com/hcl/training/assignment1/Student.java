package com.hcl.training.assignment1;

public record Student(int studentId, String name, double marks) {
    public Student {
        if (studentId <= 0 || name == null || name.isBlank() || marks < 0 || marks > 100) {
            throw new IllegalArgumentException("Student id, name, and marks must be valid");
        }
    }
}
