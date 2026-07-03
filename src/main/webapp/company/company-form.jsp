<%@ page contentType="text/html;charset=UTF-8"%>

<%@ include file="/includes/header.jsp"%>
<%@ include file="/includes/navbar.jsp"%>
<%@page import="com.job.model.Companies"%>
<link rel="stylesheet"
      href="<%= request.getContextPath() %>/assets/css/admin.css">

<%
Companies company = (Companies)request.getAttribute("company");

boolean editMode = (company != null);
%>

<div class="container-fluid">

    <div class="row">

        <!-- Sidebar -->
        <div class="col-md-2 p-0">
            <%@ include file="/includes/sidebar.jsp"%>
        </div>

        <!-- Main Content -->
        <div class="col-lg-10">

            <div class="container-fluid py-4">

                <!-- Page Header -->

                <div class="mb-4">

                    <h2 class="fw-bold">

                        <i class="bi bi-building-add"></i>

                       <%= editMode ? "Edit Company" : "Add New Company" %>

                    </h2>

                    <p class="text-muted">

                       <%= editMode ?"Update the company information." :"Enter the company details below." %>

                    </p>

                </div>

                <!-- Form Card -->

                <div class="card shadow-sm">

                    <div class="card-header">

                        <h5 class="mb-0">

                            Company Information

                        </h5>

                    </div>

                    <div class="card-body">

                        <form action="<%=request.getContextPath()%>/<%= editMode ? "company/update" : "company/add" %>" method="post">
                        
                        <% if(editMode){ %>

<input
    type="hidden"
    name="id"
    value="<%=company.getId()%>">

<% } %>
                            <!-- Company Name -->

                            <div class="mb-3">

                                <label class="form-label">

                                    Company Name

                                </label>

                                <input
type="text"
name="name"
class="form-control"
placeholder="Google, Microsoft..."
value="<%= editMode ? company.getName() : "" %>"
required>

                            </div>

                            <!-- Website -->

                            <div class="mb-3">

                                <label class="form-label">

                                    Website

                                </label>

                               <input
type="url"
name="website"
class="form-control"
placeholder="https://company.com"
value="<%= editMode ? company.getWebsite() : "" %>">

                            </div>

                            <!-- Headquarters -->

                            <div class="mb-3">

                                <label class="form-label">

                                    Headquarters

                                </label>

                               <input
type="text"
name="headquarters"
class="form-control"
placeholder="Chennai, India"
value="<%= editMode ? company.getHeadquarters() : "" %>">

                            </div>

                            <!-- Description -->

                            <div class="mb-4">

                                <label class="form-label">

                                    Description

                                </label>

                                <textarea
name="description"
rows="5"
class="form-control"
required><%= editMode ? company.getDescription() : "" %></textarea>

                            </div>

                            <!-- Buttons -->

                            <div class="d-flex justify-content-between">

                                <a href="<%=request.getContextPath()%>/company/list"
                                   class="btn btn-secondary">

                                    <i class="bi bi-arrow-left"></i>

                                    Back

                                </a>

                                <button
                                        type="submit"
                                        class="btn btn-primary">

                                    <i class="<%= editMode ?
"bi bi-pencil-square" :
"bi bi-floppy" %>"></i>

                                   <%= editMode ? "Update Company" : "Save Company" %>

                                </button>

                            </div>

                        </form>

                    </div>

                </div>

            </div>

        </div>

    </div>

</div>

<%@ include file="/includes/footer.jsp"%>