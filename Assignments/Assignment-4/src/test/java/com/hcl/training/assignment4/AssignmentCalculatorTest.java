package com.hcl.training.assignment4;

import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;

class AssignmentCalculatorTest {
    private final AssignmentCalculator calculator = new AssignmentCalculator();

    @Test
    void calculatesAverageMarks() {
        assertEquals(70.0, calculator.averageMarks(420, 6));
    }

    @Test
    void rejectsEmptyClass() {
        assertThrows(IllegalArgumentException.class, () -> calculator.averageMarks(420, 0));
    }
}
