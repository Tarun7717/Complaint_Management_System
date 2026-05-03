package com.cms.dao;

import com.cms.model.User;
import org.mindrot.jbcrypt.BCrypt;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.mongodb.core.MongoTemplate;
import org.springframework.data.mongodb.core.query.Criteria;
import org.springframework.data.mongodb.core.query.Query;
import org.springframework.stereotype.Repository;

import java.util.List;

/**
 * UserDAO - Data Access Object for User operations using Spring MongoTemplate.
 *
 * Passwords are BCrypt-hashed before storage.
 * Used by Spring controllers AND directly by the LoginServlet.
 */
@Repository
public class UserDAO {

    @Autowired
    private MongoTemplate mongoTemplate;

    // ============================================================
    // CREATE - Register new user
    // ============================================================

    /**
     * Inserts a new user. Hashes password using BCrypt.
     */
    public boolean registerUser(User user) {
        try {
            String hashed = BCrypt.hashpw(user.getPassword(), BCrypt.gensalt());
            user.setPassword(hashed);
            mongoTemplate.insert(user);
            return true;
        } catch (Exception e) {
            System.err.println("[UserDAO] Error registering user: " + e.getMessage());
            return false;
        }
    }

    // ============================================================
    // READ - Find by email / id
    // ============================================================

    public User getUserByEmail(String email) {
        try {
            return mongoTemplate.findOne(
                Query.query(Criteria.where("email").is(email)),
                User.class
            );
        } catch (Exception e) {
            System.err.println("[UserDAO] Error finding user by email: " + e.getMessage());
            return null;
        }
    }

    public User getUserById(String id) {
        try {
            return mongoTemplate.findById(id, User.class);
        } catch (Exception e) {
            System.err.println("[UserDAO] Error finding user by id: " + e.getMessage());
            return null;
        }
    }

    // ============================================================
    // LOGIN - Validate credentials
    // ============================================================

    public User validateLogin(String email, String password) {
        User user = getUserByEmail(email);
        if (user != null && BCrypt.checkpw(password, user.getPassword())) {
            return user;
        }
        return null;
    }

    // ============================================================
    // CHECK - Email exists?
    // ============================================================

    public boolean emailExists(String email) {
        return mongoTemplate.exists(
            Query.query(Criteria.where("email").is(email)),
            User.class
        );
    }

    // ============================================================
    // READ - Get all STAFF users (for admin assignment)
    // ============================================================

    public List<User> getAllStaff() {
        return mongoTemplate.find(
            Query.query(Criteria.where("role").is("STAFF")),
            User.class
        );
    }
}
