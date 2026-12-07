package com.hcl.training.assignment3;

import java.util.List;

public final class StudentRecordApp {
    private StudentRecordApp() { }

    public static void main(String[] args) {
        List<Student> students = List.of(
                new Student(1, "Asha", 82),
                new Student(2, "Ravi", 47),
                new Student(3, "Meera", 91));
        students.forEach(student -> System.out.println(student.name() + " - " + student.marks()));
    }
}
