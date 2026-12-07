# Assignment 2 — Modern Java (8–21)

## Sample output

```text
Passed students: 7
Highest mark: 96
Average mark: 65.00
Search Meera: Meera (91, grade A)
Search Unknown: No student found
```

## Explanation

The `Student` record is an immutable data carrier. The stream pipeline uses `filter` and `count` to count passing students, `mapToInt` and `max` to find the highest mark, and `mapToInt` and `average` to calculate the mean safely. Both terminal numeric operations use `orElse(0)` for an empty collection.

`findStudent` returns `Optional<Student>` rather than `null`. The caller uses `map` and `orElse` to display either the student or a friendly no-result message. The grade method uses a switch expression to map mark ranges to grade letters. The final report is a text block, making the multi-line output readable while `formatted` inserts calculated values.

Compile and run with Java 21:

```powershell
javac -d out src/main/java/com/hcl/training/assignment2/*.java
java -cp out com.hcl.training.assignment2.Assignment2
```
