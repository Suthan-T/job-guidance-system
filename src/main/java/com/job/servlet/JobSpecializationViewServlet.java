package com.job.servlet;

import java.io.IOException;

import com.job.model.JobSpecialization;
import com.job.service.JobSpecializationService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/jobspecialization/view")
public class JobSpecializationViewServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private JobSpecializationService jobSpecializationService;
    @Override
    public void init() {
        jobSpecializationService = new JobSpecializationService();
    }
    @Override
    protected void doGet(HttpServletRequest request,HttpServletResponse response)throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        JobSpecialization jobSpecialization =jobSpecializationService.getJobSpecializationById(id);

        request.setAttribute("jobSpecialization",jobSpecialization);

        String view=request.getParameter("view");
        if("user".equalsIgnoreCase(view)) {
        	request.getRequestDispatcher("/user/userjobspecialization-view.jsp")
        			.forward(request, response);
        }
        else {
        	request.getRequestDispatcher("/jobspecialization/jobspecialization-view.jsp")
        			.forward(request, response);
        }
    }
}