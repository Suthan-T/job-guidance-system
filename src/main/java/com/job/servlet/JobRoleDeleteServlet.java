package com.job.servlet;

import java.io.IOException;

import com.job.service.JobRolesService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/jobrole/delete")
public class JobRoleDeleteServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private JobRolesService jobRoleService;

    @Override
    public void init() {
        jobRoleService = new JobRolesService();
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        jobRoleService.deleteJobRole(id);

        response.sendRedirect(request.getContextPath() + "/jobrole/list");
    }
}