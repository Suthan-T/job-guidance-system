package com.job.servlet;

import java.io.IOException;

import com.job.model.JobRoles;
import com.job.service.JobRolesService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/jobrole/update")
public class JobRoleUpdateServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private JobRolesService jobRoleService;

    @Override
    public void init() {
        jobRoleService = new JobRolesService();
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        JobRoles jobRole = new JobRoles();

        jobRole.setId(Integer.parseInt(request.getParameter("id")));
        jobRole.setCid(Integer.parseInt(request.getParameter("companyId")));
        jobRole.setTitle(request.getParameter("title"));
        jobRole.setDescription(request.getParameter("description"));
        jobRole.setIndustry(request.getParameter("industry"));
        jobRole.setLocation(request.getParameter("location"));

        jobRoleService.updateJobRole(jobRole);

        response.sendRedirect(request.getContextPath() + "/jobrole/list");
    }
}