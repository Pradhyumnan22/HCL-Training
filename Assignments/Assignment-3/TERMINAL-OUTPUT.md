# Assignment 3 Submission Evidence

Repository URL:

`https://github.com/Pradhyumnan22/HCL-Training.git`

## Branch and merge workflow

The following terminal evidence records the completed collaboration workflow:

```text
PS> git switch -c assignment-3-feature
Switched to a new branch 'assignment-3-feature'

PS> javac -d out src/main/java/com/hcl/training/assignment3/*.java
PS> java -cp out com.hcl.training.assignment3.StudentRecordApp
Asha - 82
Ravi - 47
Meera - 91

PS> git commit -m "assignment-3: add student record app"
[assignment-3-feature f0237be] assignment-3: add student record app

PS> git switch main
Switched to branch 'main'

PS> git commit -m "assignment-3: document remote operations"
[main 9b5368d] assignment-3: document remote operations

PS> git merge --no-ff assignment-3-feature
Auto-merging Daily-Assignments/Assignment-3/README.md
CONFLICT (add/add): Merge conflict in Daily-Assignments/Assignment-3/README.md
Automatic merge failed; fix conflicts and then commit the result.

PS> git add Daily-Assignments/Assignment-3/README.md
PS> git commit -m "assignment-3: merge feature branch"
[main d6ec7ad] assignment-3: merge feature branch

PS> git push -u origin assignment-3-feature
branch 'assignment-3-feature' set up to track 'origin/assignment-3-feature'

PS> git push origin main
main -> main

PS> git pull --ff-only origin main
Already up to date.

PS> git status --short --branch
## main...origin/main
```

## Commit history

```text
*   d6ec7ad assignment-3: merge feature branch
|\
| * f0237be assignment-3: add student record app
* | 9b5368d assignment-3: document remote operations
|/
```

The final README contains no conflict markers, and the feature branch and merged `main` branch are available on GitHub.
