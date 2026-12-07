package com.hcl.training.assignment4;

public final class AssignmentCalculator {
    public double averageMarks(int totalMarks, int studentCount) {
        if (studentCount <= 0) {
            throw new IllegalArgumentException("Student count must be greater than zero");
        }
        return (double) totalMarks / studentCount;
    }

    public static void main(String[] args) {
        AssignmentCalculator calculator = new AssignmentCalculator();
        System.out.println("Average marks: " + calculator.averageMarks(420, 6));
    }
}
