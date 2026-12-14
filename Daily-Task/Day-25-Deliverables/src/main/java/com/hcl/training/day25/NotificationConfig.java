package com.hcl.training.day25;

import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Scope;
import org.springframework.context.annotation.Bean;

@Configuration
@ComponentScan("com.hcl.training.day25")
public class NotificationConfig {
    @Bean @Scope("singleton") public String applicationLabel() { return "HCL Notification Lab"; }
    @Bean @Scope("prototype") public NotificationTicket notificationTicket() { return new NotificationTicket(); }
}
