package com.job.servlet;

import java.io.IOException;

import com.job.model.User;
import com.job.service.UserService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/auth/register")
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private UserService userService = new UserService();
    @Override
    protected void doGet(HttpServletRequest request,HttpServletResponse response)throws ServletException, IOException {
        request.getRequestDispatcher("/auth/register.jsp")
               .forward(request, response);
    }
    @Override
    protected void doPost(HttpServletRequest request,HttpServletResponse response)throws ServletException, IOException {
        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        
        User user = new User();
        user.setFirstName(firstName);
        user.setLastName(lastName);
        user.setEmail(email);
        user.setPassword(password);

        boolean registered = userService.registerUser(user);

        if (registered) {
            response.sendRedirect(request.getContextPath()+ "/login?success=registered");

        } else {
            request.setAttribute("error","Registration failed. Email may already exist.");
            request.getRequestDispatcher("/auth/register.jsp")
                    .forward(request, response);
        }
    }
}