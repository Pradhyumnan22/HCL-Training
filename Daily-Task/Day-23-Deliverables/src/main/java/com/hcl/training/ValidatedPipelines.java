package com.hcl.training;

import java.util.List;
import java.util.Map;
import java.util.function.Predicate;
import java.util.stream.Collectors;

public final class ValidatedPipelines {
    record Order(int id, String destination, String status, double amount) { }

    private ValidatedPipelines() { }

    public static void main(String[] args) {
        List<Order> orders = List.of(
                new Order(1, "Ooty", "CONFIRMED", 4500),
                new Order(2, "Goa", "CONFIRMED", 6000),
                new Order(3, "Ooty", "CANCELLED", 4500),
                new Order(4, "Mysore", "CONFIRMED", 3800),
                new Order(5, "Goa", "PENDING", 6000));

        Predicate<Order> confirmed = order -> "CONFIRMED".equals(order.status());
        long confirmedCount = orders.stream().filter(confirmed).count();
        Map<String, Double> confirmedRevenue = orders.stream().filter(confirmed)
                .collect(Collectors.groupingBy(Order::destination, Collectors.summingDouble(Order::amount)));
        List<String> destinations = orders.stream().map(Order::destination).distinct().sorted().toList();

        require(confirmedCount == 3, "Pipeline 1 count expected 3");
        require(confirmedRevenue.equals(Map.of("Ooty", 4500.0, "Goa", 6000.0, "Mysore", 3800.0)), "Pipeline 2 revenue mismatch");
        require(destinations.equals(List.of("Goa", "Mysore", "Ooty")), "Pipeline 3 destination mismatch");

        System.out.println("Pipeline 1 confirmed count: " + confirmedCount);
        System.out.println("Pipeline 2 confirmed revenue: " + confirmedRevenue);
        System.out.println("Pipeline 3 sorted destinations: " + destinations);
        System.out.println("All stream pipelines passed known-result validation.");
    }

    private static void require(boolean condition, String message) {
        if (!condition) throw new AssertionError(message);
    }
}
