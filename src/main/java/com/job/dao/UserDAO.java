package com.job.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.job.model.User;
import com.job.util.DBConnection;

public class UserDAO {

    // Check if email already exists
    public boolean emailExists(String email) {

        String sql = "SELECT id FROM users WHERE email = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(sql)) {

            preparedStatement.setString(1, email);

            ResultSet resultSet = preparedStatement.executeQuery();

            return resultSet.next();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }


//Register a new user
public boolean registerUser(User user) {

 String sql = "INSERT INTO users (first_name, last_name, email, password) VALUES (?, ?, ?, ?)";

 try (Connection connection = DBConnection.getConnection();
      PreparedStatement preparedStatement = connection.prepareStatement(sql)) {

     preparedStatement.setString(1, user.getFirstName());
     preparedStatement.setString(2, user.getLastName());
     preparedStatement.setString(3, user.getEmail());
     preparedStatement.setString(4, user.getPassword());

     return preparedStatement.executeUpdate() > 0;

 } catch (SQLException e) {
     e.printStackTrace();
 }

 return false;
}
//Login user
public User loginUser(String email) {

 String sql = "SELECT * FROM users WHERE email = ?  AND status = true";

 try (Connection connection = DBConnection.getConnection();
      PreparedStatement preparedStatement = connection.prepareStatement(sql)) {

     preparedStatement.setString(1, email);
    // preparedStatement.setString(2, password);

     ResultSet resultSet = preparedStatement.executeQuery();

     if (resultSet.next()) {

         User user = new User();

         user.setId(resultSet.getInt("id"));
         user.setFirstName(resultSet.getString("first_name"));
         user.setLastName(resultSet.getString("last_name"));
         user.setEmail(resultSet.getString("email"));
         user.setPassword(resultSet.getString("password"));
         user.setRole(resultSet.getString("role"));
         user.setStatus(resultSet.getBoolean("status"));
         user.setCreatedAt(resultSet.getTimestamp("created_at"));
         user.setUpdatedAt(resultSet.getTimestamp("updated_at"));

         return user;
     }

 } catch (SQLException e) {
     e.printStackTrace();
 }

 return null;
}


public List<User> getAllUsers() {

    List<User> users = new ArrayList<>();

    String sql = "SELECT * FROM users";

    try (Connection connection = DBConnection.getConnection();
         PreparedStatement preparedStatement = connection.prepareStatement(sql);
         ResultSet resultSet = preparedStatement.executeQuery()) {

        while(resultSet.next()){

            User user = new User();

            user.setId(resultSet.getInt("id"));
            user.setFirstName(resultSet.getString("first_name"));
            user.setLastName(resultSet.getString("last_name"));
            user.setEmail(resultSet.getString("email"));
            user.setRole(resultSet.getString("role"));
            user.setStatus(resultSet.getBoolean("status"));

            users.add(user);

        }

    } catch (SQLException e) {

        e.printStackTrace();

    }

    return users;

}
}