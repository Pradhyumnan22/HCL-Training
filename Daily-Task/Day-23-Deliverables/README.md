# Day 23 — AI Integration: Modern Java and SQL

`ValidatedPipelines.java` contains three stream pipelines with executable known-result assertions. `ai-reports.sql` contains three project reports, and `AI-USAGE.md` records two stream corrections and two SQL corrections discovered during review.

Run the Java validation with:

```powershell
mvn clean package
java -cp target/classes com.hcl.training.ValidatedPipelines
```

Run the SQL reports after the Day 19 schema and seed scripts. The SQL is intentionally reviewed against known results; it requires a MySQL connection for live execution.
