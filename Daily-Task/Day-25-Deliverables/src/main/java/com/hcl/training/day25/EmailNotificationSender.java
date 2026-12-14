package com.hcl.training.day25;

import org.springframework.context.annotation.Primary;
import org.springframework.stereotype.Component;

@Primary
@Component("emailSender")
public class EmailNotificationSender implements NotificationSender {
    public void send(String recipient, String message) { System.out.println("EMAIL -> " + recipient + ": " + message); }
}
