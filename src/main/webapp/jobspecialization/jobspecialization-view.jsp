<%@ page contentType="text/html;charset=UTF-8"%>
<%@page import="com.job.model.JobSpecialization"%>
<%@ include file="/includes/header.jsp"%>
<%@ include file="/includes/admin-navbar.jsp"%>
<link rel="stylesheet"
	href="<%=request.getContextPath()%>/assets/css/admin.css">
<%
JobSpecialization specialization = (JobSpecialization) request.getAttribute("jobSpecialization");
%>
<div class="container-fluid">
	<div class="row">
		<!-- Sidebar -->
		<div class="col-md-2 p-0">
			<%@ include file="/includes/admin-sidebar.jsp"%>
		</div>
		<!-- Main Content -->
		<div class="col-lg-10">
			<div class="container-fluid py-4">
				<!-- Page Heading -->
				<div class="mb-4">
					<h2 class="fw-bold">
						<i class="bi bi-diagram-3-fill text-primary"></i> Job
						Specialization Details
					</h2>
					<p class="text-muted">View complete specialization information.
					</p>
				</div>
				<!-- Details Card -->
				<div class="card shadow-sm">
					<div class="card-header">
						<h5 class="mb-0">Specialization Information</h5>
					</div>
					<div class="card-body">
						<table class="table table-bordered align-middle">
							<tr>
								<th width="30%">ID</th>
								<td><%=specialization.getId()%></td>
							</tr>
							<tr>
								<th>Job Role</th>
								<td><span class="badge bg-primary fs-6"> <%=specialization.getJobTitle()%>
								</span></td>
							</tr>
							<tr>
								<th>Experience Level</th>
								<td><%=specialization.getExperience()%></td>
							</tr>
							<tr>
								<th>Responsibilities</th>
								<td style="white-space: pre-wrap;"><%=specialization.getResponsibilities()%>
								</td>
							</tr>
							<tr>
								<th>Salary Range</th>
								<td><span class="badge bg-success fs-6"> <%=specialization.getSalary()%>
								</span></td>
							</tr>
						</table>
						<div class="d-flex justify-content-between mt-4">
							<a href="<%=request.getContextPath()%>/jobspecialization/list"
								class="btn btn-secondary"> <i class="bi bi-arrow-left"></i>
								Back
							</a> <a
								href="<%=request.getContextPath()%>/jobspecialization/edit?id=<%=specialization.getId()%>"
								class="btn btn-warning"> <i class="bi bi-pencil-square"></i>
								Edit Specialization
							</a>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
</div>
<%@ include file="/includes/footer.jsp"%>