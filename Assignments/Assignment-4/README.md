# Assignment 4 — Maven, IDE, and Debugging

This is a standard Maven Java project using `src/main/java` and `src/test/java`. JUnit Jupiter is the one external dependency because it provides repeatable tests for the corrected calculation and invalid-input validation.

Run the required phases:

```powershell
mvn compile
mvn test
mvn package
java -cp target/classes com.hcl.training.assignment4.AssignmentCalculator
```

The logical-defect investigation, breakpoint procedure, variable inspection, correction, and stack-trace analysis are documented in `DEBUGGING-REPORT.md`.
