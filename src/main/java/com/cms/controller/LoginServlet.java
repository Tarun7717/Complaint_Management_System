package com.cms.controller;

import com.cms.dao.UserDAO;
import com.cms.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.springframework.web.context.WebApplicationContext;
import org.springframework.web.context.support.WebApplicationContextUtils;

import java.io.IOException;

/**
 * LoginServlet - Handles user login (Servlet layer).
 *
 * GET  /login  → Show login.jsp
 * POST /login  → Validate credentials, create session, redirect by role
 *
 * Uses Spring's WebApplicationContextUtils to get the UserDAO bean
 * so we benefit from Spring's DI without making this a Spring controller.
 */
@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private UserDAO userDAO;

    private static final String ADMIN_EMAIL    = "admin@gmail.com";
    private static final String ADMIN_PASSWORD = "admin123";

    @Override
    public void init() throws ServletException {
        // Retrieve the Spring-managed UserDAO bean
        WebApplicationContext ctx = WebApplicationContextUtils
            .getRequiredWebApplicationContext(getServletContext());
        this.userDAO = ctx.getBean(UserDAO.class);
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session != null && session.getAttribute("userId") != null) {
            redirectByRole(req, res, (String) session.getAttribute("role"));
            return;
        }
        req.getRequestDispatcher("/WEB-INF/jsp/login.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String email    = req.getParameter("email").trim().toLowerCase();
        String password = req.getParameter("password");

        if (email.isEmpty() || password.isEmpty()) {
            req.setAttribute("error", "Email and password are required.");
            req.getRequestDispatcher("/WEB-INF/jsp/login.jsp").forward(req, res);
            return;
        }

        // Hardcoded admin check first
        if (ADMIN_EMAIL.equals(email) && ADMIN_PASSWORD.equals(password)) {
            HttpSession session = req.getSession(true);
            session.setAttribute("userId",    "admin");
            session.setAttribute("userName",  "Administrator");
            session.setAttribute("userEmail", ADMIN_EMAIL);
            session.setAttribute("role",      "ADMIN");
            session.setMaxInactiveInterval(30 * 60);
            res.sendRedirect(req.getContextPath() + "/adminDashboard");
            return;
        }

        // DB lookup
        User user = userDAO.validateLogin(email, password);
        if (user == null) {
            req.setAttribute("error", "Invalid email or password.");
            req.getRequestDispatcher("/WEB-INF/jsp/login.jsp").forward(req, res);
            return;
        }

        HttpSession session = req.getSession(true);
        session.setAttribute("userId",    user.getId());
        session.setAttribute("userName",  user.getName());
        session.setAttribute("userEmail", user.getEmail());
        session.setAttribute("role",      user.getRole());
        session.setMaxInactiveInterval(30 * 60);

        redirectByRole(req, res, user.getRole());
    }

    private void redirectByRole(HttpServletRequest req, HttpServletResponse res, String role)
            throws IOException {
        String ctx = req.getContextPath();
        if ("ADMIN".equals(role))  { res.sendRedirect(ctx + "/adminDashboard"); return; }
        if ("STAFF".equals(role))  { res.sendRedirect(ctx + "/staffDashboard"); return; }
        res.sendRedirect(ctx + "/dashboard");
    }
}
