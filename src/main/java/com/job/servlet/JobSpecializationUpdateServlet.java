package com.job.servlet;

import java.io.IOException;

import com.job.model.JobSpecialization;
import com.job.service.JobSpecializationService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/jobspecialization/update")
public class JobSpecializationUpdateServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private JobSpecializationService jobSpecializationService;

    @Override
    public void init() {
        jobSpecializationService = new JobSpecializationService();
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        JobSpecialization jobSpecialization =
                new JobSpecialization();

        jobSpecialization.setId(
                Integer.parseInt(request.getParameter("id")));
        jobSpecialization.setJid(
                Integer.parseInt(request.getParameter("jobId")));
        jobSpecialization.setExperience(
                request.getParameter("experience"));
        jobSpecialization.setResponsibilities(
                request.getParameter("responsibilities"));
        jobSpecialization.setSalary(
                request.getParameter("salary"));

        jobSpecializationService.updateJobSpecialization(
                jobSpecialization);

        response.sendRedirect(
                request.getContextPath() + "/jobspecialization/list");
    }
}