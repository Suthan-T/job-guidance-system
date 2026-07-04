<%@ page contentType="text/html;charset=UTF-8"%>

<%@page import="java.util.List"%>
<%@page import="com.job.model.Companies"%>
<%@page import="com.job.model.JobRoles"%>
<%@ include file="/includes/header.jsp"%>
<%@ include file="/includes/navbar.jsp"%>

<link rel="stylesheet"
      href="<%=request.getContextPath()%>/assets/css/admin.css">

<%@page import="com.job.model.JobRoles"%>

<%
JobRoles jobRole = (JobRoles) request.getAttribute("jobRole");

List<Companies> companies =
        (List<Companies>) request.getAttribute("companies");

boolean editMode = (jobRole != null);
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

                <!-- Heading -->

                <div class="mb-4">

                    <h2 class="fw-bold">

    <i class="bi bi-briefcase-fill text-primary"></i>

    <%= editMode ? "Edit Job Role" : "Add New Job Role" %>

</h2>

<p class="text-muted">

    <%= editMode ?
        "Update the job role information." :
        "Fill in the details of the job role." %>

</p>

                </div>

                <!-- Card -->

                <div class="card shadow-sm">

                    <div class="card-header">

                        <h5 class="mb-0">
                            Job Role Information
                        </h5>

                    </div>

                    <div class="card-body">

                       <form action="<%=request.getContextPath()%>/<%= editMode ? "jobrole/update" : "jobrole/add" %>"
      method="post">

                            <!-- Company -->
                            <% if(editMode){ %>

<input
    type="hidden"
    name="id"
    value="<%=jobRole.getId()%>">

<% } %>

                            <div class="mb-3">

                                <label class="form-label">

                                    Company

                                </label>

                                <select
                                        name="companyId"
                                        class="form-select"
                                        required>

                                    <option value="">

                                        Select Company

                                    </option>

                                    <%
                                    if(companies != null){

                                        for(Companies company : companies){
                                    %>
<option
    value="<%=company.getId()%>"
    <%= (editMode && company.getId() == jobRole.getCid()) ? "selected" : "" %>>

    <%=company.getName()%>

</option>

                                    <%
                                        }
                                    }
                                    %>

                                </select>

                            </div>

                            <!-- Job Title -->

                            <div class="mb-3">

                                <label class="form-label">

                                    Job Title

                                </label>

                                <input
    type="text"
    name="title"
    class="form-control"
    placeholder="Java Developer"
    value="<%= editMode ? jobRole.getTitle() : "" %>"
    required>

                            </div>

                            <!-- Industry -->

                            <div class="mb-3">

                                <label class="form-label">

                                    Industry

                                </label>

                                <input
    type="text"
    name="industry"
    class="form-control"
    placeholder="Information Technology"
    value="<%= editMode ? jobRole.getIndustry() : "" %>"
    required>

                            </div>

                            <!-- Location -->

                            <div class="mb-3">

                                <label class="form-label">

                                    Location

                                </label>

                                <input
    type="text"
    name="location"
    class="form-control"
    placeholder="Chennai"
    value="<%= editMode ? jobRole.getLocation() : "" %>"
    required>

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
    placeholder="Enter job description..."
    required><%= editMode ? jobRole.getDescription() : "" %></textarea>

                            </div>

                            <!-- Buttons -->

                            <div class="d-flex justify-content-between">

                                <a href="<%=request.getContextPath()%>/jobrole/list"
                                   class="btn btn-secondary">

                                    <i class="bi bi-arrow-left"></i>

                                    Back

                                </a>

                                <button
    type="submit"
    class="btn btn-primary">

    <i class="<%= editMode ? "bi bi-pencil-square" : "bi bi-floppy" %>"></i>

    <%= editMode ? "Update Job Role" : "Save Job Role" %>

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