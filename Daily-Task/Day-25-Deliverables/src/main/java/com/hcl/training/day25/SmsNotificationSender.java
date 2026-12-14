package com.hcl.training.day25;

import org.springframework.stereotype.Component;

@Component("smsSender")
public class SmsNotificationSender implements NotificationSender {
    public void send(String recipient, String message) { System.out.println("SMS -> " + recipient + ": " + message); }
}
