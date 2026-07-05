package com.job.servlet;

import java.io.IOException;
import java.util.List;

import com.job.model.JobRoles;
import com.job.model.JobSpecialization;
import com.job.service.JobRolesService;
import com.job.service.JobSpecializationService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/jobspecialization/edit")
public class JobSpecializationEditServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private JobSpecializationService jobSpecializationService;
    private JobRolesService jobRolesService;
    @Override
    public void init() {
        jobSpecializationService = new JobSpecializationService();
        jobRolesService = new JobRolesService();
    }
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        JobSpecialization jobSpecialization =jobSpecializationService.getJobSpecializationById(id);

        List<JobRoles> jobRoles = jobRolesService.getAllJobRoles();

        request.setAttribute("jobSpecialization", jobSpecialization);
        request.setAttribute("jobRoles", jobRoles);
        request.getRequestDispatcher("/jobspecialization/jobspecialization-form.jsp")
                .forward(request, response);
    }
}