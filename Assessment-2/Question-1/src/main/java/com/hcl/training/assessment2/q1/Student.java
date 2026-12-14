package com.hcl.training.assessment2.q1;

import java.util.Map;

public record Student(int id, String name, String department, int semester, Map<String, Double> marks) {
    public Student { marks = Map.copyOf(marks); }
    public double totalMarks() { return marks.values().stream().mapToDouble(Double::doubleValue).sum(); }
    public double averageMarks() { return marks.values().stream().mapToDouble(Double::doubleValue).average().orElse(0); }
}
