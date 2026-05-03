package com.cms.controller;

import com.cms.dao.ComplaintDAO;
import com.cms.model.Complaint;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.List;

/**
 * StaffDashboardController - Spring MVC controller for the staff dashboard.
 *
 * GET /staffDashboard → Complaints assigned to the logged-in staff member.
 * STAFF-only (AuthFilter enforces this).
 */
@Controller
public class StaffDashboardController {

    @Autowired
    private ComplaintDAO complaintDAO;

    @GetMapping("/staffDashboard")
    public String staffDashboard(HttpSession session, Model model) {

        String role   = (String) session.getAttribute("role");
        String userId = (String) session.getAttribute("userId");

        if (!"STAFF".equals(role) && !"ADMIN".equals(role)) {
            return "redirect:/login";
        }

        List<Complaint> assigned = complaintDAO.getComplaintsByStaffId(userId);

        long inProgress = assigned.stream().filter(c -> "IN_PROGRESS".equals(c.getStatus())).count();
        long resolved   = assigned.stream().filter(c -> "RESOLVED".equals(c.getStatus())).count();

        model.addAttribute("assignedComplaints", assigned);
        model.addAttribute("inProgress",         inProgress);
        model.addAttribute("resolved",           resolved);

        return "staffDashboard";
    }
}
