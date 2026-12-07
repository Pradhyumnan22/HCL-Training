package com.hcl.training;

import java.util.List;
import java.util.Map;

public final class ModernJavaLab {
    private ModernJavaLab() { }

    sealed interface Shape permits Circle, Rectangle, Triangle { }
    record Circle(double radius) implements Shape { }
    record Rectangle(double width, double height) implements Shape { }
    record Triangle(double base, double height) implements Shape { }

    sealed interface BookingStatus permits Confirmed, Pending, Cancelled { }
    record Confirmed() implements BookingStatus { }
    record Pending() implements BookingStatus { }
    record Cancelled() implements BookingStatus { }

    record Invoice(long id, String traveller, double amount, String status) { }

    public static void main(String[] args) {
        System.out.println("=== Shape area with exhaustive pattern switch ===");
        List<Shape> shapes = List.of(new Circle(3), new Rectangle(4, 5), new Triangle(6, 2));
        shapes.forEach(shape -> System.out.println(shape + " area=" + area(shape)));

        System.out.println("\n=== Booking status switch expression ===");
        List<BookingStatus> statuses = List.of(new Confirmed(), new Pending(), new Cancelled());
        statuses.forEach(status -> System.out.println(status + " -> " + statusMessage(status)));

        System.out.println("\n=== Immutable collections and input cleanup ===");
        List<String> destinations = List.of("Ooty", "Goa", "Mysore");
        System.out.println("Immutable destinations: " + destinations);
        try {
            destinations.add("Chennai");
        } catch (UnsupportedOperationException e) {
            System.out.println("List.of mutation rejected: " + e.getClass().getSimpleName());
        }
        System.out.println("Cleaned input: '" + cleanInput("  Ooty  ") + "'");
        System.out.println("Blank input: " + cleanInput("   ").isBlank());

        System.out.println("\n=== Invoice email text block ===");
        Invoice invoice = new Invoice(101, "Meera", 4500, "CONFIRMED");
        System.out.println(invoiceEmail(invoice));
        System.out.println("Map.of metadata: " + Map.of("channel", "email", "format", "text"));
    }

    static double area(Shape shape) {
        return switch (shape) {
            case Circle circle -> Math.PI * circle.radius() * circle.radius();
            case Rectangle rectangle -> rectangle.width() * rectangle.height();
            case Triangle triangle -> 0.5 * triangle.base() * triangle.height();
        };
    }

    static String statusMessage(BookingStatus status) {
        return switch (status) {
            case Confirmed confirmed -> "Booking confirmed";
            case Pending pending -> "Awaiting payment";
            case Cancelled cancelled -> "Booking cancelled";
        };
    }

    static String cleanInput(String input) {
        return input == null ? "" : input.strip();
    }

    static String invoiceEmail(Invoice invoice) {
        return """
                Subject: Tour booking invoice #%d

                Hello %s,

                Your booking is %s.
                Total amount: ₹%.2f

                Thank you for travelling with us.
                """.formatted(invoice.id(), invoice.traveller(), invoice.status(), invoice.amount());
    }
}
