package com.job.servlet;

import java.io.IOException;
import java.util.List;

import com.job.model.Companies;
import com.job.service.CompaniesService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/company/list")
public class CompanyListServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private CompaniesService companyService;

    @Override
    public void init() {
        companyService = new CompaniesService();
    }

    @Override
    protected void doGet(HttpServletRequest request,HttpServletResponse response)throws ServletException, IOException {

        List<Companies> companies = companyService.getAllCompanies();
        request.setAttribute("companies", companies);

        String view = request.getParameter("view");
        if ("user".equalsIgnoreCase(view)) {
            request.getRequestDispatcher("/user/usercompany-list.jsp")
                    .forward(request, response);
        } else {
            request.getRequestDispatcher("/company/company-list.jsp")
                    .forward(request, response);
        }
    }
}