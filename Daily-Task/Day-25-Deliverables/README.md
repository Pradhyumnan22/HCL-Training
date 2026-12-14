# Day 25 — Spring Core Concepts

`NotificationService` uses constructor injection and a qualified SMS sender. `EmailNotificationSender` is marked `@Primary`, demonstrating the default choice when no qualifier is supplied. Component scanning discovers the service and senders, while `@PostConstruct` and `@PreDestroy` log the bean lifecycle.

The configuration also demonstrates singleton scope with `applicationLabel` and prototype scope with `NotificationTicket`. Run with `mvn clean compile exec:java`.

Bean plan: `NotificationService` is the application service; `EmailNotificationSender` and `SmsNotificationSender` are interchangeable strategies; `NotificationConfig` owns explicit scoped beans. Constructor injection keeps dependencies required and immutable.
