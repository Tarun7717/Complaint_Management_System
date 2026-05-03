package com.cms.config;

import com.cms.controller.LoginServlet;
import com.cms.controller.LogoutServlet;
import com.cms.controller.RegisterServlet;
import org.springframework.boot.web.servlet.ServletRegistrationBean;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

/**
 * ServletConfig - Registers Jakarta Servlets with Spring Boot.
 *
 * This bridges the traditional Servlet world with Spring Boot's
 * embedded Tomcat, so @WebServlet annotations work correctly.
 */
@Configuration
public class ServletConfig {

    @Bean
    public ServletRegistrationBean<LoginServlet> loginServlet() {
        return new ServletRegistrationBean<>(new LoginServlet(), "/login");
    }

    @Bean
    public ServletRegistrationBean<RegisterServlet> registerServlet() {
        return new ServletRegistrationBean<>(new RegisterServlet(), "/register");
    }

    @Bean
    public ServletRegistrationBean<LogoutServlet> logoutServlet() {
        return new ServletRegistrationBean<>(new LogoutServlet(), "/logout");
    }
}
