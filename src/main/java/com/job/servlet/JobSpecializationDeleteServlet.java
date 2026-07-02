package com.job.servlet;

import java.io.IOException;

import com.job.service.JobSpecializationService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/jobspecialization/delete")
public class JobSpecializationDeleteServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private JobSpecializationService jobSpecializationService;

    @Override
    public void init() {
        jobSpecializationService = new JobSpecializationService();
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(
                request.getParameter("id"));

        jobSpecializationService.deleteJobSpecialization(id);

        response.sendRedirect(
                request.getContextPath() + "/jobspecialization/list");
    }
}