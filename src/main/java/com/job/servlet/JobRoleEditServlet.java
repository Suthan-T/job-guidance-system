package com.job.servlet;

import java.io.IOException;
import java.util.List;

import com.job.model.Companies;
import com.job.model.JobRoles;
import com.job.service.CompaniesService;
import com.job.service.JobRolesService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/jobrole/edit")
public class JobRoleEditServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private JobRolesService jobRoleService;
    private CompaniesService companyService;

    @Override
    public void init() {
        jobRoleService = new JobRolesService();
        companyService = new CompaniesService();
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        JobRoles jobRole = jobRoleService.getJobRoleById(id);

        List<Companies> companies = companyService.getAllCompanies();

        request.setAttribute("jobRole", jobRole);
        request.setAttribute("companies", companies);

        request.getRequestDispatcher("/jobrole/jobrole-form.jsp")
                .forward(request, response);
    }
}