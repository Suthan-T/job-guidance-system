package com.job.servlet;

import java.util.List;
import java.io.IOException;
import com.job.model.JobRoles;
import com.job.model.JobSpecialization;
import com.job.service.JobRolesService;
import com.job.service.JobSpecializationService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/jobspecialization/add")
public class JobSpecializationAddServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private JobSpecializationService jobSpecializationService;
    private JobRolesService jobRolesService;
    @Override
    public void init() {
        jobSpecializationService = new JobSpecializationService();
        jobRolesService = new JobRolesService();
    }  
    @Override
    protected void doGet(HttpServletRequest request,HttpServletResponse response)throws ServletException, IOException {

        List<JobRoles> jobRoles =jobRolesService.getAllJobRoles();

        request.setAttribute("jobRoles", jobRoles);
        request.getRequestDispatcher(
                "/jobspecialization/jobspecialization-form.jsp")
                .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,HttpServletResponse response)throws ServletException, IOException {

        JobSpecialization jobSpecialization = new JobSpecialization();

        jobSpecialization.setJid(Integer.parseInt(request.getParameter("jobId")));
        jobSpecialization.setExperience(request.getParameter("experience"));
        jobSpecialization.setResponsibilities(request.getParameter("responsibilities"));
        jobSpecialization.setSalary(request.getParameter("salary"));

        jobSpecializationService.addJobSpecialization(jobSpecialization);

        response.sendRedirect(request.getContextPath() + "/jobspecialization/list");
    }
}