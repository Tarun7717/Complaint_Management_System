package com.cms.model;

import java.util.Date;

/**
 * Comment - Embedded document inside a Complaint.
 * Stored as an array inside the MongoDB complaint document.
 */
public class Comment {

    private String userId;
    private String userName;
    private String message;
    private Date   timestamp;

    public Comment() {
        this.timestamp = new Date();
    }

    public Comment(String userId, String userName, String message) {
        this.userId    = userId;
        this.userName  = userName;
        this.message   = message;
        this.timestamp = new Date();
    }

    public String getUserId()                    { return userId; }
    public void   setUserId(String userId)       { this.userId = userId; }

    public String getUserName()                  { return userName; }
    public void   setUserName(String userName)   { this.userName = userName; }

    public String getMessage()                   { return message; }
    public void   setMessage(String message)     { this.message = message; }

    public Date   getTimestamp()                 { return timestamp; }
    public void   setTimestamp(Date timestamp)   { this.timestamp = timestamp; }
}
