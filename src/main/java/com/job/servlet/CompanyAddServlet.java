package com.job.servlet;

import java.io.IOException;

import com.job.model.Companies;
import com.job.service.CompaniesService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/company/add")
public class CompanyAddServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private CompaniesService companyService;

    @Override
    public void init() {
        companyService = new CompaniesService();
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        Companies company = new Companies();

        company.setName(request.getParameter("name"));
        company.setDescription(request.getParameter("description"));
        company.setWebsite(request.getParameter("website"));
        company.setHeadquarters(request.getParameter("headquarters"));

        companyService.addCompany(company);

        response.sendRedirect(request.getContextPath() + "/company/list");
    }
    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("/company/company-form.jsp")
               .forward(request, response);
    }
}