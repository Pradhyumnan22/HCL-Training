package com.hcl.training.assessment2.q1;

import java.util.List;
import java.util.Map;
import java.util.concurrent.CompletableFuture;
import java.util.function.Predicate;
import java.util.stream.Collectors;

public final class PerformanceReport {
    private PerformanceReport() { }
    public static void main(String[] args) {
        List<Student> students = List.of(
                s(1,"Asha","Computer Science",4,82,88,79), s(2,"Ravi","Commerce",3,47,52,49),
                s(3,"Meera","Computer Science",4,91,94,90), s(4,"Kiran","Physics",2,55,61,58),
                s(5,"Nila","Commerce",3,38,45,41), s(6,"Dev","Computer Science",4,74,78,81),
                s(7,"Ishaan","Physics",2,49,53,51), s(8,"Tara","Commerce",3,68,72,70),
                s(9,"Arun","Physics",2,50,56,54), s(10,"Pooja","Computer Science",4,96,92,98));
        Predicate<Student> above75 = student -> student.averageMarks() > 75;
        System.out.println("Students: " + students);
        System.out.println("Above 75: " + students.stream().filter(above75).map(Student::name).toList());
        System.out.println("Highest total: " + students.stream().max(java.util.Comparator.comparingDouble(Student::totalMarks)).orElseThrow());
        System.out.println("Department statistics: " + departmentStats(students));
        System.out.println("Sorted totals: " + students.stream().sorted(java.util.Comparator.comparingDouble(Student::totalMarks).reversed()).map(Student::name).toList());
        System.out.println("Missing search: " + students.stream().filter(s -> s.id() == 999).findFirst().map(Student::name).orElse("Student unavailable"));
        System.out.println("Async report: " + CompletableFuture.supplyAsync(() -> departmentStats(students)).join());
    }
    static Map<String, String> departmentStats(List<Student> students) {
        return students.stream().collect(Collectors.groupingBy(Student::department,
                Collectors.collectingAndThen(Collectors.toList(), group -> group.size() + " students, avg=" +
                        String.format("%.2f", group.stream().mapToDouble(Student::averageMarks).average().orElse(0)))));
    }
    private static Student s(int id,String n,String d,int sem,double a,double b,double c) { return new Student(id,n,d,sem,Map.of("Java",a,"SQL",b,"Maths",c)); }
}
