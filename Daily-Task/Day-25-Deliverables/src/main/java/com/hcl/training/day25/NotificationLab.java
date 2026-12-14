package com.hcl.training.day25;

import org.springframework.context.annotation.AnnotationConfigApplicationContext;

public final class NotificationLab {
    private NotificationLab() { }
    public static void main(String[] args) {
        try (var context = new AnnotationConfigApplicationContext(NotificationConfig.class)) {
            var service = context.getBean(NotificationService.class);
            service.notifyUser("student@example.com", "Your report is ready");
            var first = context.getBean(NotificationTicket.class);
            var second = context.getBean(NotificationTicket.class);
            System.out.println("Prototype scope creates distinct objects: " + (first != second));
            System.out.println("Singleton label is reused: " + (context.getBean("applicationLabel") == context.getBean("applicationLabel")));
        }
    }
}
