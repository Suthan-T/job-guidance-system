package com.job.service;

import com.job.dao.UserDAO;
import com.job.model.User;

public class UserService {

    private final UserDAO userDAO = new UserDAO();

    // Register User
    public boolean registerUser(User user) {

        if (user == null) {
            return false;
        }

        // Remove spaces
        user.setFirstName(user.getFirstName().trim());
        user.setLastName(user.getLastName().trim());
        user.setEmail(user.getEmail().trim().toLowerCase());
        user.setPassword(user.getPassword().trim());

        // Basic Validation
        if (user.getFirstName().isEmpty()
                || user.getLastName().isEmpty()
                || user.getEmail().isEmpty()
                || user.getPassword().isEmpty()) {

            return false;
        }

        // Check whether email already exists
        if (userDAO.emailExists(user.getEmail())) {
            return false;
        }

        // Save User
        return userDAO.registerUser(user);
    }

 // Login User
    public User loginUser(String email, String password) {

        if (email == null || password == null) {
            return null;
        }

        email = email.trim().toLowerCase();
        password = password.trim();

        if (email.isEmpty() || password.isEmpty()) {
            return null;
        }

        User user = userDAO.loginUser(email);

        if (user != null && user.getPassword().equals(password)) {
            return user;
        }

        return null;
    }
    public java.util.List<User> getAllUsers() {

        return userDAO.getAllUsers();

    }
}