# Assignment 1

This assignment stores ten students in an immutable `List<Student>`. It uses:

- `Predicate<Student>` to select students with marks greater than or equal to 50.
- `Function<Student, String>` to create a display string.
- `Consumer<String>` to print each result.

Run with Java 21:

```powershell
javac -d out src/main/java/com/hcl/training/assignment1/*.java
java -cp out com.hcl.training.assignment1.Assignment1
```
