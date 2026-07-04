<%@ page contentType="text/html;charset=UTF-8"%>

<%@page import="com.job.model.JobRoles"%>

<%@ include file="/includes/header.jsp"%>
<%@ include file="/includes/navbar.jsp"%>

<link rel="stylesheet"
      href="<%=request.getContextPath()%>/assets/css/admin.css">

<%
JobRoles jobRole = (JobRoles) request.getAttribute("jobRole");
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

                        Job Role Details

                    </h2>

                    <p class="text-muted">

                        Complete information about the selected job role.

                    </p>

                </div>

                <!-- Card -->

                <div class="card shadow-sm">

                    <div class="card-header">

                        <h5 class="mb-0">

                            Job Information

                        </h5>

                    </div>

                    <div class="card-body">

                        <div class="row mb-4">

                            <div class="col-md-6">

                                <label class="fw-bold text-muted">

                                    <i class="bi bi-briefcase"></i>

                                    Job Title

                                </label>

                                <p class="fs-5">

                                    <%=jobRole.getTitle()%>

                                </p>

                            </div>

                            <div class="col-md-6">

                                <label class="fw-bold text-muted">

                                    <i class="bi bi-building"></i>

                                    Company

                                </label>

                                <p>

                                    <span class="badge bg-primary fs-6">

                                        <%=jobRole.getCompanyName()%>

                                    </span>

                                </p>

                            </div>

                        </div>

                        <div class="row mb-4">

                            <div class="col-md-6">

                                <label class="fw-bold text-muted">

                                    <i class="bi bi-diagram-3"></i>

                                    Industry

                                </label>

                                <p>

                                    <%=jobRole.getIndustry()%>

                                </p>

                            </div>

                            <div class="col-md-6">

                                <label class="fw-bold text-muted">

                                    <i class="bi bi-geo-alt"></i>

                                    Location

                                </label>

                                <p>

                                    <span class="badge bg-secondary">

                                        <%=jobRole.getLocation()%>

                                    </span>

                                </p>

                            </div>

                        </div>

                        <div class="mb-4">

                            <label class="fw-bold text-muted">

                                <i class="bi bi-card-text"></i>

                                Description

                            </label>

                            <div class="border rounded p-3 bg-light">

                                <%=jobRole.getDescription()%>

                            </div>

                        </div>

                        <hr>

                        <div class="d-flex justify-content-between">

                            <a href="<%=request.getContextPath()%>/jobrole/list"
                               class="btn btn-secondary">

                                <i class="bi bi-arrow-left"></i>

                                Back

                            </a>

                            <a href="<%=request.getContextPath()%>/jobrole/edit?id=<%=jobRole.getId()%>"
                               class="btn btn-warning">

                                <i class="bi bi-pencil-square"></i>

                                Edit Job Role

                            </a>

                        </div>

                    </div>

                </div>

            </div>

        </div>

    </div>

</div>

<%@ include file="/includes/footer.jsp"%>