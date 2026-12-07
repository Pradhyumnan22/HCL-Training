package com.hcl.training.assignment2;

import java.util.List;
import java.util.Optional;

public final class Assignment2 {
    private Assignment2() { }

    public static void main(String[] args) {
        List<Student> students = List.of(
                new Student(1, "Asha", 82), new Student(2, "Ravi", 47),
                new Student(3, "Meera", 91), new Student(4, "Kiran", 55),
                new Student(5, "Nila", 38), new Student(6, "Dev", 74),
                new Student(7, "Ishaan", 49), new Student(8, "Tara", 68),
                new Student(9, "Arun", 50), new Student(10, "Pooja", 96));

        long passed = students.stream().filter(student -> student.marks() >= 50).count();
        int highestMark = students.stream().mapToInt(Student::marks).max().orElse(0);
        double averageMark = students.stream().mapToInt(Student::marks).average().orElse(0);

        Optional<Student> found = findStudent(students, "Meera");
        Optional<Student> missing = findStudent(students, "Unknown");

        System.out.println("Passed students: " + passed);
        System.out.println("Highest mark: " + highestMark);
        System.out.printf("Average mark: %.2f%n", averageMark);
        System.out.println("Search Meera: " + found.map(Assignment2::display).orElse("No student found"));
        System.out.println("Search Unknown: " + missing.map(Assignment2::display).orElse("No student found"));
        System.out.println(report(students, passed, highestMark, averageMark));
    }

    static Optional<Student> findStudent(List<Student> students, String name) {
        return students.stream().filter(student -> student.name().equalsIgnoreCase(name)).findFirst();
    }

    static String grade(int marks) {
        return switch (marks / 10) {
            case 10, 9 -> "A";
            case 8 -> "B";
            case 7 -> "C";
            case 6 -> "D";
            default -> marks >= 50 ? "E" : "F";
        };
    }

    private static String display(Student student) {
        return student.name() + " (" + student.marks() + ", grade " + grade(student.marks()) + ")";
    }

    static String report(List<Student> students, long passed, int highestMark, double averageMark) {
        StringBuilder rows = new StringBuilder();
        students.forEach(student -> rows.append("- ").append(display(student)).append("\n"));
        return """
                === Student Performance Report ===
                Passed: %d/%d
                Highest mark: %d
                Average mark: %.2f
                Students:
                %s
                """.formatted(passed, students.size(), highestMark, averageMark, rows);
    }
}
