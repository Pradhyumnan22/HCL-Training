package com.hcl.training.assignment1;

import java.util.List;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.function.Predicate;

public final class Assignment1 {
    private Assignment1() { }

    public static void main(String[] args) {
        List<Student> students = List.of(
                new Student(1, "Asha", 82),
                new Student(2, "Ravi", 47),
                new Student(3, "Meera", 91),
                new Student(4, "Kiran", 55),
                new Student(5, "Nila", 38),
                new Student(6, "Dev", 74),
                new Student(7, "Ishaan", 49),
                new Student(8, "Tara", 68),
                new Student(9, "Arun", 50),
                new Student(10, "Pooja", 96));

        Predicate<Student> scoredAtLeast50 = student -> student.marks() >= 50;
        Function<Student, String> displayString = student ->
                "Student " + student.studentId() + " - " + student.name() + " : " + student.marks() + " marks";
        Consumer<String> printer = System.out::println;

        System.out.println("Students scoring 50 or above:");
        students.stream()
                .filter(scoredAtLeast50)
                .map(displayString)
                .forEach(printer);
    }
}
