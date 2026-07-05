package com.job.servlet;

import java.io.IOException;
import java.util.List;

import com.job.model.JobSpecialization;
import com.job.service.JobSpecializationService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/jobspecialization/list")
public class JobSpecializationListServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private JobSpecializationService jobSpecializationService;
    @Override
    public void init() {
        jobSpecializationService = new JobSpecializationService();
    }
    @Override
    protected void doGet(HttpServletRequest request,HttpServletResponse response)throws ServletException, IOException {

        List<JobSpecialization> jobSpecializations = jobSpecializationService.getAllJobSpecializations();

        request.setAttribute("jobSpecializations",jobSpecializations);

        String view = request.getParameter("view");
        if ("user".equalsIgnoreCase(view)) {
            request.getRequestDispatcher("/user/userjobspecialization-list.jsp")
                    .forward(request, response);
        } else {
            request.getRequestDispatcher("/company/company-list.jsp")
                    .forward(request, response);
        }
    }
}