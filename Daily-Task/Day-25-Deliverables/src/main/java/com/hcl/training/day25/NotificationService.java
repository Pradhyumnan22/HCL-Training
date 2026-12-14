package com.hcl.training.day25;

import jakarta.annotation.PostConstruct;
import jakarta.annotation.PreDestroy;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.stereotype.Service;

@Service
public class NotificationService {
    private final NotificationSender sender;

    public NotificationService(@Qualifier("smsSender") NotificationSender sender) { this.sender = sender; }
    @PostConstruct void start() { System.out.println("NotificationService started with constructor injection"); }
    public void notifyUser(String recipient, String message) { sender.send(recipient, message); }
    @PreDestroy void stop() { System.out.println("NotificationService stopped"); }
}
