package com.cms;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.builder.SpringApplicationBuilder;
import org.springframework.boot.web.servlet.support.SpringBootServletInitializer;

/**
 * ComplaintManagementApplication - Spring Boot entry point.
 *
 * Extends SpringBootServletInitializer so the app can also
 * be deployed as a WAR to an external Tomcat if needed.
 */
@SpringBootApplication
public class ComplaintManagementApplication extends SpringBootServletInitializer {

    @Override
    protected SpringApplicationBuilder configure(SpringApplicationBuilder application) {
        return application.sources(ComplaintManagementApplication.class);
    }

    public static void main(String[] args) {
        SpringApplication.run(ComplaintManagementApplication.class, args);
    }
}
