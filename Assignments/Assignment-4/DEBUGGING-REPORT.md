# Assignment 4 Debugging Report

## Logical defect and correction

The deliberate defect was an integer-division implementation:

```java
return totalMarks / studentCount;
```

With `totalMarks = 425` and `studentCount = 6`, variable inspection at the return breakpoint showed the expected mathematical result was `70.8333...`, but integer division produced `70.0`. The correction was:

```java
return (double) totalMarks / studentCount;
```

The current source contains the corrected cast, and the JUnit test verifies the decimal-safe behavior.

## Debugger procedure

1. Set a breakpoint on the return statement in `averageMarks`.
2. Run with `totalMarks = 425` and `studentCount = 6`.
3. Inspect `totalMarks`, `studentCount`, and the expression `totalMarks / studentCount`.
4. Observe integer division truncation.
5. Add the `(double)` cast, rerun, and inspect the corrected value.

## Stack trace analysis

Example:

```text
java.lang.IllegalArgumentException: Student count must be greater than zero
    at com.hcl.training.assignment4.AssignmentCalculator.averageMarks(AssignmentCalculator.java:6)
    at com.hcl.training.assignment4.AssignmentCalculatorTest.rejectsEmptyClass(AssignmentCalculatorTest.java:18)
```

- Exception type: `IllegalArgumentException`.
- Likely source: caller supplied `studentCount <= 0`.
- Next debugging step: inspect the caller input and confirm the validation branch is reached.
- The fix is intentional validation rather than allowing division by zero or invalid business data.

## Maven execution output

```text
mvn compile  -> BUILD SUCCESS
mvn test     -> Tests run: 2, Failures: 0, Errors: 0
mvn package  -> BUILD SUCCESS
```
