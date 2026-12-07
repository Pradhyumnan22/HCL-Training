package com.hcl.training.assignment2;

public record Student(int id, String name, int marks) {
    public Student {
        if (id <= 0 || name == null || name.isBlank() || marks < 0 || marks > 100) {
            throw new IllegalArgumentException("Invalid student data");
        }
    }
}
