<%@page import="com.job.model.Companies"%>

<%
Companies company = (Companies) request.getAttribute("company");
%>

<%@ include file="/includes/header.jsp"%>
<%@ include file="/includes/navbar.jsp"%>
<link rel="stylesheet"
      href="<%= request.getContextPath() %>/assets/css/admin.css">
      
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

                <div class="d-flex justify-content-between align-items-center mb-4">

                    <div>

                        <h2 class="fw-bold">

                            <i class="bi bi-building"></i>

                            Company Details

                        </h2>

                        <p class="text-muted">

                            View complete information about the selected company.

                        </p>

                    </div>

                    <a href="<%=request.getContextPath()%>/company/list"
                       class="btn btn-secondary">

                        <i class="bi bi-arrow-left"></i>

                        Back

                    </a>

                </div>

                <!-- Details Card -->

                <div class="card shadow-sm">

                    <div class="card-header">

                        <h5 class="mb-0">

                            Company Information

                        </h5>

                    </div>

                    <div class="card-body">

                        <div class="row mb-4">

                            <div class="col-md-6">

                                <label class="fw-bold text-secondary">

                                    Company ID

                                </label>

                                <p>

                                    <span class="badge bg-primary">

                                        <%=company.getId()%>

                                    </span>

                                </p>

                            </div>

                            <div class="col-md-6">

                                <label class="fw-bold text-secondary">

                                    Company Name

                                </label>

                                <p class="fs-5 fw-semibold">

                                    <%=company.getName()%>

                                </p>

                            </div>

                        </div>

                        <div class="row mb-4">

                            <div class="col-md-6">

                                <label class="fw-bold text-secondary">

                                    Website

                                </label>

                                <p>

                                    <a href="<%=company.getWebsite()%>"
                                       target="_blank"
                                       class="btn btn-outline-primary btn-sm">

                                        <i class="bi bi-globe"></i>

                                        Visit Website

                                    </a>

                                </p>

                            </div>

                            <div class="col-md-6">

                                <label class="fw-bold text-secondary">

                                    Headquarters

                                </label>

                                <p>

                                    <span class="badge bg-secondary">

                                        <i class="bi bi-geo-alt-fill"></i>

                                        <%=company.getHeadquarters()%>

                                    </span>

                                </p>

                            </div>

                        </div>

                        <div class="mb-4">

                            <label class="fw-bold text-secondary">

                                Description

                            </label>

                            <div class="border rounded p-3 bg-light">

                                <%=company.getDescription()%>

                            </div>

                        </div>

                        <hr>

                        <div class="d-flex justify-content-end gap-2">

                            <a href="<%=request.getContextPath()%>/company/edit?id=<%=company.getId()%>"
                               class="btn btn-warning">

                                <i class="bi bi-pencil-square"></i>

                                Edit

                            </a>

                            <a href="<%=request.getContextPath()%>/company/delete?id=<%=company.getId()%>"
                               class="btn btn-danger"
                               onclick="return confirm('Delete this company?');">

                                <i class="bi bi-trash"></i>

                                Delete

                            </a>

                        </div>

                    </div>

                </div>

            </div>

        </div>

    </div>

</div>

<%@ include file="/includes/footer.jsp"%>