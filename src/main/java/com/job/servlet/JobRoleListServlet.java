package com.job.servlet;

import java.io.IOException;
import java.util.List;

import com.job.model.JobRoles;
import com.job.service.JobRolesService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/jobrole/list")
public class JobRoleListServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private JobRolesService jobRoleService;
    @Override
    public void init() {
        jobRoleService = new JobRolesService();
    }
    @Override
    protected void doGet(HttpServletRequest request,HttpServletResponse response)throws ServletException, IOException {
        List<JobRoles> jobRoles = jobRoleService.getAllJobRoles();

        request.setAttribute("jobRoles", jobRoles);

        String view = request.getParameter("view");
        if ("user".equalsIgnoreCase(view)) {
            request.getRequestDispatcher("/user/userjobrole-list.jsp")
                   .forward(request, response);
        } else {
            request.getRequestDispatcher("/jobrole/jobrole-list.jsp")
                   .forward(request, response);
        }
    }
}