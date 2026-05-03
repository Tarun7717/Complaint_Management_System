package com.cms.controller;

import com.cms.dao.ComplaintDAO;
import com.cms.dao.UserDAO;
import com.cms.model.Comment;
import com.cms.model.Complaint;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.io.IOException;
import java.util.List;

/**
 * ComplaintController - Spring MVC controller for all complaint operations.
 *
 * GET  /complaint          → Show add complaint form
 * POST /complaint          → Submit new complaint (with optional file upload)
 * GET  /viewComplaints     → List complaints (user: own, admin: all with search)
 * GET  /complaintDetails   → Single complaint detail view
 * POST /updateStatus       → Update complaint status (ADMIN only)
 * POST /assignComplaint    → Assign complaint to staff (ADMIN only)
 * POST /addComment         → Post a comment on a complaint
 */
@Controller
public class ComplaintController {

    @Autowired
    private ComplaintDAO complaintDAO;

    @Autowired
    private UserDAO userDAO;

    private static final String UPLOAD_DIR = "uploads";

    // ============================================================
    // SHOW FORM - GET /complaint
    // ============================================================

    @GetMapping("/complaint")
    public String showComplaintForm() {
        return "addComplaint";
    }

    // ============================================================
    // SUBMIT - POST /complaint
    // ============================================================

    @PostMapping("/complaint")
    public String submitComplaint(
            @RequestParam("title")       String title,
            @RequestParam("description") String description,
            @RequestParam("category")    String category,
            @RequestParam("priority")    String priority,
            @RequestParam(value = "location", defaultValue = "") String location,
            @RequestParam(value = "file", required = false) MultipartFile file,
            HttpSession session,
            Model model) {

        String userId   = (String) session.getAttribute("userId");
        String userName = (String) session.getAttribute("userName");

        if (title.trim().isEmpty() || description.trim().isEmpty()) {
            model.addAttribute("error", "Title and Description are required.");
            return "addComplaint";
        }

        String filePath = null;

        // Handle optional file upload
        if (file != null && !file.isEmpty()) {
            try {
                // Save to uploads/ directory relative to working dir
                String uploadPath = System.getProperty("user.dir") + File.separator + UPLOAD_DIR;
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) uploadDir.mkdirs();

                String safeFileName = System.currentTimeMillis() + "_" + file.getOriginalFilename();
                file.transferTo(new File(uploadPath + File.separator + safeFileName));
                filePath = UPLOAD_DIR + "/" + safeFileName;
            } catch (IOException e) {
                System.err.println("[ComplaintController] File upload error: " + e.getMessage());
            }
        }

        Complaint complaint = new Complaint();
        complaint.setTitle(title.trim());
        complaint.setDescription(description.trim());
        complaint.setCategory(category);
        complaint.setPriority(priority);
        complaint.setLocation(location.trim());
        complaint.setUserId(userId);
        complaint.setUserName(userName);
        complaint.setFilePath(filePath);

        boolean saved = complaintDAO.addComplaint(complaint);

        if (saved) {
            return "redirect:/viewComplaints?success=added";
        } else {
            model.addAttribute("error", "Failed to submit complaint. Please try again.");
            return "addComplaint";
        }
    }

    // ============================================================
    // VIEW LIST - GET /viewComplaints
    // ============================================================

    @GetMapping("/viewComplaints")
    public String viewComplaints(
            @RequestParam(required = false) String keyword,
            @RequestParam(required = false) String status,
            @RequestParam(required = false) String category,
            @RequestParam(required = false) String priority,
            @RequestParam(defaultValue = "1") int page,
            HttpSession session,
            Model model) {

        String userId = (String) session.getAttribute("userId");
        String role   = (String) session.getAttribute("role");

        List<Complaint> complaints;
        long totalCount;

        if ("ADMIN".equals(role)) {
            complaints = complaintDAO.searchComplaints(keyword, status, category, priority, page);
            totalCount = complaintDAO.getTotalComplaintsCount();
        } else {
            complaints = complaintDAO.getComplaintsByUserId(userId, page);
            totalCount = complaintDAO.getComplaintsCountByUserId(userId);
        }

        int totalPages = (int) Math.ceil((double) totalCount / complaintDAO.getPageSize());

        model.addAttribute("complaints",      complaints);
        model.addAttribute("currentPage",     page);
        model.addAttribute("totalPages",      Math.max(totalPages, 1));
        model.addAttribute("keyword",         keyword);
        model.addAttribute("filterStatus",    status);
        model.addAttribute("filterCategory",  category);
        model.addAttribute("filterPriority",  priority);

        return "viewComplaints";
    }

    // ============================================================
    // DETAILS - GET /complaintDetails?id=
    // ============================================================

    @GetMapping("/complaintDetails")
    public String complaintDetails(@RequestParam String id, Model model) {

        if (id == null || id.trim().isEmpty()) {
            return "redirect:/viewComplaints";
        }

        Complaint complaint = complaintDAO.getComplaintById(id.trim());
        if (complaint == null) {
            return "error404";
        }

        model.addAttribute("complaint", complaint);
        model.addAttribute("allStaff",  userDAO.getAllStaff());
        return "complaintDetails";
    }

    // ============================================================
    // UPDATE STATUS - POST /updateStatus (ADMIN only)
    // ============================================================

    @PostMapping("/updateStatus")
    public String updateStatus(
            @RequestParam String complaintId,
            @RequestParam String status,
            HttpSession session) {

        String role = (String) session.getAttribute("role");

        // Both ADMIN and STAFF are allowed to update status
        if (!"ADMIN".equals(role) && !"STAFF".equals(role)) {
            return "redirect:/login";
        }

        if (complaintId == null || complaintId.trim().isEmpty()) {
            return "redirect:/dashboard?error=invalid_status";
        }

        // ADMIN can set any status; STAFF can only set IN_PROGRESS or RESOLVED
        boolean isValid;
        if ("ADMIN".equals(role)) {
            String[] adminValid = {"PENDING", "IN_PROGRESS", "RESOLVED", "REJECTED"};
            isValid = false;
            for (String s : adminValid) if (s.equals(status)) { isValid = true; break; }
        } else {
            isValid = "IN_PROGRESS".equals(status) || "RESOLVED".equals(status);
        }

        if (!isValid) {
            return "redirect:/complaintDetails?id=" + complaintId.trim() + "&error=invalid_status";
        }

        boolean updated = complaintDAO.updateStatus(complaintId.trim(), status);
        return updated
            ? "redirect:/complaintDetails?id=" + complaintId.trim() + "&success=status_updated"
            : "redirect:/complaintDetails?id=" + complaintId.trim() + "&error=update_failed";
    }

    // ============================================================
    // ASSIGN TO STAFF - POST /assignComplaint (ADMIN only)
    // ============================================================

    @PostMapping("/assignComplaint")
    public String assignComplaint(
            @RequestParam String complaintId,
            @RequestParam String staffId,
            HttpSession session) {

        if (!"ADMIN".equals(session.getAttribute("role"))) {
            return "redirect:/login";
        }

        var staff = userDAO.getUserById(staffId);
        if (staff == null) {
            return "redirect:/complaintDetails?id=" + complaintId + "&error=staff_not_found";
        }

        boolean assigned = complaintDAO.assignToStaff(complaintId, staffId, staff.getName());
        return assigned
            ? "redirect:/complaintDetails?id=" + complaintId + "&success=assigned"
            : "redirect:/complaintDetails?id=" + complaintId + "&error=assign_failed";
    }

    // ============================================================
    // ADD COMMENT - POST /addComment
    // ============================================================

    @PostMapping("/addComment")
    public String addComment(
            @RequestParam String complaintId,
            @RequestParam String message,
            HttpSession session) {

        String userId   = (String) session.getAttribute("userId");
        String userName = (String) session.getAttribute("userName");

        if (message == null || message.trim().isEmpty() || message.length() > 1000) {
            return "redirect:/complaintDetails?id=" + complaintId + "&error=invalid_comment";
        }

        Comment comment = new Comment(userId, userName, message.trim());
        boolean added   = complaintDAO.addComment(complaintId, comment);

        return added
            ? "redirect:/complaintDetails?id=" + complaintId + "&success=comment_added"
            : "redirect:/complaintDetails?id=" + complaintId + "&error=comment_failed";
    }
}
