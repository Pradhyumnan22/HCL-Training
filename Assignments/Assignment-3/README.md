# Assignment 3 — Git Fundamentals and Collaboration

This student-record application stores immutable `Student` records and prints their details. The parent HCL Training repository is the Git repository used for this exercise.

## Maven/Java preparation

The application uses standard Java 21 source layout and can be compiled with:

```powershell
javac -d out src/main/java/com/hcl/training/assignment3/*.java
java -cp out com.hcl.training.assignment3.StudentRecordApp
```

## Collaboration workflow

1. Feature branch: `assignment-3-feature`
2. Feature commit: `assignment-3: add student record app`
3. Main-branch documentation commit created a deliberate conflict in this README.
4. The feature branch was merged with `--no-ff`; the conflict was resolved by retaining both workflow explanations.
5. The final merge was pushed to `origin/main`; the feature branch was also pushed for collaboration evidence.

## Conflict resolution

The conflict was in this README's workflow section. Both branches added valid documentation, so the resolution kept the feature-branch steps and the main-branch remote-operation notes together. The final file contains no conflict markers.

## Remote operations

The feature branch was pushed with `git push -u origin assignment-3-feature`, and the merged `main` branch was pushed with `git push origin main`. Remote synchronization was confirmed by `git status --short --branch`.

The main branch review also requires checking `git diff`, confirming only intended Assignment 3 files are staged, and verifying the remote with `git pull --ff-only origin main`.

The repository URL is `https://github.com/Pradhyumnan22/HCL-Training.git`.
