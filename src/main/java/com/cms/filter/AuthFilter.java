package com.cms.filter;

import jakarta.servlet.*;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.springframework.boot.web.servlet.FilterRegistrationBean;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import java.io.IOException;

/**
 * AuthFilter - Authentication and Authorization filter.
 *
 * Registered as a Spring-managed servlet filter that intercepts all requests.
 * - Allows public routes (login, register, static files)
 * - Redirects unauthenticated users to /login
 * - Enforces role-based access (ADMIN pages only for ADMIN role)
 */
public class AuthFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) {
        System.out.println("[AuthFilter] Initialized.");
    }

    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest  request  = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) res;
        HttpSession         session  = request.getSession(false);

        String uri         = request.getRequestURI();
        String contextPath = request.getContextPath();

        // Step 1: Allow public resources
        if (isPublicResource(uri, contextPath)) {
            chain.doFilter(req, res);
            return;
        }

        // Step 2: Check authentication
        boolean loggedIn = session != null && session.getAttribute("userId") != null;
        if (!loggedIn) {
            response.sendRedirect(contextPath + "/login");
            return;
        }

        // Step 3: Role-based access control
        String role = (String) session.getAttribute("role");

        if (uri.contains("/admin") && !"ADMIN".equals(role)) {
            response.sendRedirect(contextPath + "/dashboard?error=unauthorized");
            return;
        }

        if (uri.contains("/staff") && !"STAFF".equals(role) && !"ADMIN".equals(role)) {
            response.sendRedirect(contextPath + "/dashboard?error=unauthorized");
            return;
        }

        chain.doFilter(req, res);
    }

    private boolean isPublicResource(String uri, String contextPath) {
        if (uri.equals(contextPath + "/login")    ||
            uri.equals(contextPath + "/register") ||
            uri.equals(contextPath + "/"))        return true;

        return uri.endsWith(".css") || uri.endsWith(".js") ||
               uri.endsWith(".png") || uri.endsWith(".jpg") ||
               uri.endsWith(".ico") || uri.endsWith(".gif");
    }

    @Override
    public void destroy() {
        System.out.println("[AuthFilter] Destroyed.");
    }

    // ============================================================
    // Spring configuration to register this filter
    // ============================================================

    @Configuration
    public static class AuthFilterConfig {

        @Bean
        public FilterRegistrationBean<AuthFilter> authFilterRegistration() {
            FilterRegistrationBean<AuthFilter> registration = new FilterRegistrationBean<>();
            registration.setFilter(new AuthFilter());
            registration.addUrlPatterns("/*");
            registration.setName("AuthFilter");
            registration.setOrder(1);
            return registration;
        }
    }
}
