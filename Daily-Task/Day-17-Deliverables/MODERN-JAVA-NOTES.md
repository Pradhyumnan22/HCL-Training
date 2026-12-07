# Day 17 Modern Java Deliverable

`ModernJavaLab` demonstrates Java 9–21 features in the travel-booking domain:

- Records model `Circle`, `Rectangle`, `Triangle`, booking statuses, and invoices.
- The sealed `Shape` hierarchy is exhaustively handled by a pattern-matching switch.
- The sealed `BookingStatus` hierarchy uses a switch expression with no default branch, so the compiler checks completeness.
- `List.of` and `Map.of` provide immutable collections; an attempted list mutation is caught as `UnsupportedOperationException`.
- `strip` and `isBlank` clean user input.
- A text block generates the invoice email template.
- `var`-style inference is not needed everywhere; explicit types remain where they make the API clearer.
