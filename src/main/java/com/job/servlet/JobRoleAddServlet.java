package com.job.servlet;

import java.io.IOException;

import java.util.List;
import com.job.model.Companies;
import com.job.service.CompaniesService;

import com.job.model.JobRoles;
import com.job.service.JobRolesService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/jobrole/add")
public class JobRoleAddServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private JobRolesService jobRoleService;
    private CompaniesService companyService;

    @Override
    public void init() {
        jobRoleService = new JobRolesService();
        companyService = new CompaniesService();
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        JobRoles jobRole = new JobRoles();

        jobRole.setCid(Integer.parseInt(request.getParameter("companyId")));
        jobRole.setTitle(request.getParameter("title"));
        jobRole.setDescription(request.getParameter("description"));
        jobRole.setIndustry(request.getParameter("industry"));
        jobRole.setLocation(request.getParameter("location"));

        jobRoleService.addJobRole(jobRole);

        response.sendRedirect(request.getContextPath() + "/jobrole/list");
    }
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        List<Companies> companies = companyService.getAllCompanies();

        request.setAttribute("companies", companies);

        request.getRequestDispatcher("/jobrole/jobrole-form.jsp")
               .forward(request, response);
    }
}