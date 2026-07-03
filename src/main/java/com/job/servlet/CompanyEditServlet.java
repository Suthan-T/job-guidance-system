package com.job.servlet;

import java.io.IOException;

import com.job.model.Companies;
import com.job.service.CompaniesService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/company/edit")
public class CompanyEditServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private CompaniesService companyService;

    @Override
    public void init() {
        companyService = new CompaniesService();
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        Companies company = companyService.getCompanyById(id);

        request.setAttribute("company", company);

        request.getRequestDispatcher("/company/company-form.jsp")
               .forward(request, response);
    }
}