package com.cms.dao;

import com.cms.model.Comment;
import com.cms.model.Complaint;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Sort;
import org.springframework.data.mongodb.core.MongoTemplate;
import org.springframework.data.mongodb.core.query.Criteria;
import org.springframework.data.mongodb.core.query.Query;
import org.springframework.data.mongodb.core.query.Update;
import org.springframework.stereotype.Repository;

import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.regex.Pattern;

/**
 * ComplaintDAO - Data Access Object for Complaint operations using Spring MongoTemplate.
 *
 * Handles CRUD, search, filter and pagination for the complaints collection.
 */
@Repository
public class ComplaintDAO {

    @Autowired
    private MongoTemplate mongoTemplate;

    private static final int PAGE_SIZE = 10;

    // ============================================================
    // CREATE
    // ============================================================

    public boolean addComplaint(Complaint complaint) {
        try {
            long count = mongoTemplate.count(new Query(), Complaint.class);
            complaint.setComplaintId(String.format("CMP-%04d", count + 1));
            complaint.setStatus("PENDING");
            complaint.setCreatedAt(new Date());
            complaint.setUpdatedAt(new Date());
            mongoTemplate.insert(complaint);
            return true;
        } catch (Exception e) {
            System.err.println("[ComplaintDAO] Error adding complaint: " + e.getMessage());
            return false;
        }
    }

    // ============================================================
    // READ - By ID
    // ============================================================

    public Complaint getComplaintById(String id) {
        try {
            return mongoTemplate.findById(id, Complaint.class);
        } catch (Exception e) {
            System.err.println("[ComplaintDAO] Error fetching complaint by ID: " + e.getMessage());
            return null;
        }
    }

    // ============================================================
    // READ - All complaints (admin, paginated)
    // ============================================================

    public List<Complaint> getAllComplaints(int page) {
        Query q = new Query()
            .with(Sort.by(Sort.Direction.DESC, "createdAt"))
            .skip((long) (page - 1) * PAGE_SIZE)
            .limit(PAGE_SIZE);
        return mongoTemplate.find(q, Complaint.class);
    }

    public long getTotalComplaintsCount() {
        return mongoTemplate.count(new Query(), Complaint.class);
    }

    // ============================================================
    // READ - By userId (user's own complaints)
    // ============================================================

    public List<Complaint> getComplaintsByUserId(String userId, int page) {
        Query q = Query.query(Criteria.where("userId").is(userId))
            .with(Sort.by(Sort.Direction.DESC, "createdAt"))
            .skip((long) (page - 1) * PAGE_SIZE)
            .limit(PAGE_SIZE);
        return mongoTemplate.find(q, Complaint.class);
    }

    public long getComplaintsCountByUserId(String userId) {
        return mongoTemplate.count(
            Query.query(Criteria.where("userId").is(userId)),
            Complaint.class
        );
    }

    // ============================================================
    // READ - By staffId (complaints assigned to a staff member)
    // ============================================================

    public List<Complaint> getComplaintsByStaffId(String staffId) {
        Query q = Query.query(Criteria.where("assignedStaffId").is(staffId))
            .with(Sort.by(Sort.Direction.DESC, "createdAt"));
        return mongoTemplate.find(q, Complaint.class);
    }

    // ============================================================
    // SEARCH - Keyword + filter
    // ============================================================

    public List<Complaint> searchComplaints(String keyword, String status,
                                             String category, String priority, int page) {
        List<Criteria> criteriaList = new ArrayList<>();

        if (keyword != null && !keyword.trim().isEmpty()) {
            Pattern p = Pattern.compile(keyword.trim(), Pattern.CASE_INSENSITIVE);
            criteriaList.add(new Criteria().orOperator(
                Criteria.where("title").regex(p),
                Criteria.where("description").regex(p)
            ));
        }
        if (status   != null && !status.isEmpty())   criteriaList.add(Criteria.where("status").is(status));
        if (category != null && !category.isEmpty()) criteriaList.add(Criteria.where("category").is(category));
        if (priority != null && !priority.isEmpty()) criteriaList.add(Criteria.where("priority").is(priority));

        Query q;
        if (criteriaList.isEmpty()) {
            q = new Query();
        } else {
            Criteria combined = new Criteria().andOperator(criteriaList.toArray(new Criteria[0]));
            q = Query.query(combined);
        }
        q.with(Sort.by(Sort.Direction.DESC, "createdAt"))
         .skip((long) (page - 1) * PAGE_SIZE)
         .limit(PAGE_SIZE);

        return mongoTemplate.find(q, Complaint.class);
    }

    // ============================================================
    // UPDATE - Status
    // ============================================================

    public boolean updateStatus(String complaintId, String newStatus) {
        try {
            Query q = Query.query(Criteria.where("id").is(complaintId));
            Update u = new Update()
                .set("status", newStatus)
                .set("updatedAt", new Date());
            mongoTemplate.updateFirst(q, u, Complaint.class);
            return true;
        } catch (Exception e) {
            System.err.println("[ComplaintDAO] Error updating status: " + e.getMessage());
            return false;
        }
    }

    // ============================================================
    // UPDATE - Assign to staff
    // ============================================================

    public boolean assignToStaff(String complaintId, String staffId, String staffName) {
        try {
            Query q = Query.query(Criteria.where("id").is(complaintId));
            Update u = new Update()
                .set("assignedStaffId",   staffId)
                .set("assignedStaffName", staffName)
                .set("status",            "IN_PROGRESS")
                .set("updatedAt",         new Date());
            mongoTemplate.updateFirst(q, u, Complaint.class);
            return true;
        } catch (Exception e) {
            System.err.println("[ComplaintDAO] Error assigning complaint: " + e.getMessage());
            return false;
        }
    }

    // ============================================================
    // UPDATE - Add comment (push to array)
    // ============================================================

    public boolean addComment(String complaintId, Comment comment) {
        try {
            Query q = Query.query(Criteria.where("id").is(complaintId));
            Update u = new Update()
                .push("comments", comment)
                .set("updatedAt", new Date());
            mongoTemplate.updateFirst(q, u, Complaint.class);
            return true;
        } catch (Exception e) {
            System.err.println("[ComplaintDAO] Error adding comment: " + e.getMessage());
            return false;
        }
    }

    // ============================================================
    // STATS
    // ============================================================

    public long countByStatus(String status) {
        return mongoTemplate.count(
            Query.query(Criteria.where("status").is(status)),
            Complaint.class
        );
    }

    public long countByStatusAndUser(String status, String userId) {
        return mongoTemplate.count(
            Query.query(Criteria.where("status").is(status).and("userId").is(userId)),
            Complaint.class
        );
    }

    public int getPageSize() { return PAGE_SIZE; }
}
