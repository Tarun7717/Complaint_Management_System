package com.cms.controller;

import com.cms.dao.ComplaintDAO;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

/**
 * AdminDashboardController - Spring MVC controller for the admin dashboard.
 *
 * GET /adminDashboard → System-wide stats and all complaints with inline status update.
 * ADMIN-only (AuthFilter enforces this).
 */
@Controller
public class AdminDashboardController {

    @Autowired
    private ComplaintDAO complaintDAO;

    @GetMapping("/adminDashboard")
    public String adminDashboard(@RequestParam(defaultValue = "1") int page,
                                  HttpSession session, Model model) {

        if (!"ADMIN".equals(session.getAttribute("role"))) {
            return "redirect:/login";
        }

        long pending    = complaintDAO.countByStatus("PENDING");
        long inProgress = complaintDAO.countByStatus("IN_PROGRESS");
        long resolved   = complaintDAO.countByStatus("RESOLVED");
        long rejected   = complaintDAO.countByStatus("REJECTED");
        long total      = complaintDAO.getTotalComplaintsCount();

        int totalPages = (int) Math.ceil((double) total / complaintDAO.getPageSize());
        if (totalPages < 1) totalPages = 1;

        model.addAttribute("allComplaints", complaintDAO.getAllComplaints(page));
        model.addAttribute("pending",       pending);
        model.addAttribute("inProgress",    inProgress);
        model.addAttribute("resolved",      resolved);
        model.addAttribute("rejected",      rejected);
        model.addAttribute("total",         total);
        model.addAttribute("currentPage",   page);
        model.addAttribute("totalPages",    totalPages);

        return "adminDashboard";
    }
}
