package com.cms.controller;

import com.cms.dao.ComplaintDAO;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

/**
 * DashboardController - Spring MVC controller for the user dashboard.
 *
 * GET /dashboard → Shows stat cards and recent complaints for the logged-in USER.
 */
@Controller
public class DashboardController {

    @Autowired
    private ComplaintDAO complaintDAO;

    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {

        String userId = (String) session.getAttribute("userId");
        String role   = (String) session.getAttribute("role");

        // Redirect ADMIN / STAFF to their own dashboards
        if ("ADMIN".equals(role)) return "redirect:/adminDashboard";
        if ("STAFF".equals(role)) return "redirect:/staffDashboard";

        long pending    = complaintDAO.countByStatusAndUser("PENDING",     userId);
        long inProgress = complaintDAO.countByStatusAndUser("IN_PROGRESS", userId);
        long resolved   = complaintDAO.countByStatusAndUser("RESOLVED",    userId);
        long rejected   = complaintDAO.countByStatusAndUser("REJECTED",    userId);
        long total      = complaintDAO.getComplaintsCountByUserId(userId);

        model.addAttribute("complaints",  complaintDAO.getComplaintsByUserId(userId, 1));
        model.addAttribute("pending",     pending);
        model.addAttribute("inProgress",  inProgress);
        model.addAttribute("resolved",    resolved);
        model.addAttribute("rejected",    rejected);
        model.addAttribute("total",       total);

        return "dashboard";
    }
}
