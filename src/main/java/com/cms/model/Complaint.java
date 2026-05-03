package com.cms.model;

import org.springframework.data.annotation.Id;
import org.springframework.data.mongodb.core.mapping.Document;

import java.util.ArrayList;
import java.util.Date;
import java.util.List;

/**
 * Complaint - Spring Data MongoDB document for the "complaints" collection.
 *
 * Status Flow: PENDING → IN_PROGRESS → RESOLVED / REJECTED
 * Categories: college, municipal, corporate
 * Priority: low, medium, high
 */
@Document(collection = "complaints")
public class Complaint {

    @Id
    private String id;
    private String complaintId;       // Auto-generated: CMP-0001
    private String title;
    private String description;
    private String category;          // college / municipal / corporate
    private String priority;          // low / medium / high
    private String status;            // PENDING / IN_PROGRESS / RESOLVED / REJECTED
    private String location;
    private String userId;
    private String userName;
    private String assignedStaffId;
    private String assignedStaffName;
    private String filePath;
    private Date   createdAt;
    private Date   updatedAt;
    private List<Comment> comments;

    public Complaint() {
        this.status    = "PENDING";
        this.createdAt = new Date();
        this.updatedAt = new Date();
        this.comments  = new ArrayList<>();
    }

    public String getId()                              { return id; }
    public void   setId(String id)                    { this.id = id; }

    public String getComplaintId()                    { return complaintId; }
    public void   setComplaintId(String complaintId)  { this.complaintId = complaintId; }

    public String getTitle()                          { return title; }
    public void   setTitle(String title)              { this.title = title; }

    public String getDescription()                    { return description; }
    public void   setDescription(String description)  { this.description = description; }

    public String getCategory()                       { return category; }
    public void   setCategory(String category)        { this.category = category; }

    public String getPriority()                       { return priority; }
    public void   setPriority(String priority)        { this.priority = priority; }

    public String getStatus()                         { return status; }
    public void   setStatus(String status)            { this.status = status; }

    public String getLocation()                       { return location; }
    public void   setLocation(String location)        { this.location = location; }

    public String getUserId()                         { return userId; }
    public void   setUserId(String userId)            { this.userId = userId; }

    public String getUserName()                       { return userName; }
    public void   setUserName(String userName)        { this.userName = userName; }

    public String getAssignedStaffId()                { return assignedStaffId; }
    public void   setAssignedStaffId(String s)        { this.assignedStaffId = s; }

    public String getAssignedStaffName()              { return assignedStaffName; }
    public void   setAssignedStaffName(String s)      { this.assignedStaffName = s; }

    public String getFilePath()                       { return filePath; }
    public void   setFilePath(String filePath)        { this.filePath = filePath; }

    public Date   getCreatedAt()                      { return createdAt; }
    public void   setCreatedAt(Date createdAt)        { this.createdAt = createdAt; }

    public Date   getUpdatedAt()                      { return updatedAt; }
    public void   setUpdatedAt(Date updatedAt)        { this.updatedAt = updatedAt; }

    public List<Comment> getComments()                { return comments; }
    public void   setComments(List<Comment> comments) { this.comments = comments; }

    public void addComment(Comment comment) {
        if (this.comments == null) this.comments = new ArrayList<>();
        this.comments.add(comment);
    }
}
