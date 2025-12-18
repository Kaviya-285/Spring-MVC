package com.sample.service;

import com.sample.dao.UserDao;
import com.sample.model.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class UserService {

    @Autowired
    private UserDao userDao;

    private final BCryptPasswordEncoder passwordEncoder = new BCryptPasswordEncoder();

    // ✅ Save user (Registration)
    public void saveUser(User user) {
        user.setPassword(passwordEncoder.encode(user.getPassword()));
        userDao.save(user);
    }

    // ✅ Check if email exists
    public boolean emailExists(String email) {
        return userDao.emailExists(email);
    }

    // ✅ Validate Login
    public boolean validateLogin(String email, String rawPassword) {

        User user = userDao.findByEmail(email);

        if (user == null) {
            return false;
        }

        return passwordEncoder.matches(rawPassword, user.getPassword());
    }

    // ✅ Get all users (Dashboard)
    public List<User> getAllUsers() {
        return userDao.getAllUsers();
    }
}
