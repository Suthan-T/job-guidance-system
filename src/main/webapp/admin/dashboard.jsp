<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="java.util.List"%>
<%@ page import="com.job.service.CompaniesService"%>
<%@ page import="com.job.service.JobRolesService"%>
<%@ page import="com.job.service.JobSpecializationService"%>
<%@ page import="com.job.service.UserService"%>
<%@ include file="/includes/header.jsp"%>
<%@ include file="/includes/admin-navbar.jsp"%>
<link rel="stylesheet"
	href="<%=request.getContextPath()%>/assets/css/admin.css">
<div class="container-fluid">
	<div class="row">
		<!-- Sidebar -->
		<div class="col-md-2 p-0">
			<%@ include file="/includes/admin-sidebar.jsp"%>
		</div>
		<!-- Main Content -->
		<div class="col-md-10 dashboard-content">
			<div class="p-4">
				<%
				CompaniesService companyService = new CompaniesService();
				JobRolesService jobRoleService = new JobRolesService();
				JobSpecializationService specializationService = new JobSpecializationService();
				UserService userService = new UserService();

				int companyCount = companyService.getAllCompanies().size();
				int jobRoleCount = jobRoleService.getAllJobRoles().size();
				int specializationCount = specializationService.getAllJobSpecializations().size();
				int userCount = userService.getAllUsers().size();

				String adminName = (String) session.getAttribute("userName");

				if (adminName == null) {
					adminName = "Admin";
				}
				%>
				<h2 class="fw-bold">
					Welcome,
					<%=adminName%>
					👋
				</h2>
				<p class="text-muted">Welcome to the Job Guidance System
					AdminPanel.</p>
				<hr>
				<!-- Statistics Cards -->
				<div class="row g-4">
					<!-- Companies -->
					<div class="col-lg-3 col-md-6">
						<div class="card shadow-sm dashboard-card">
							<div class="card-body">
								<div class="d-flex justify-content-between align-items-center">
									<div>
										<h6 class="text-muted">Companies</h6>
										<h2 class="fw-bold"><%=companyCount%></h2>
									</div>
									<i class="bi bi-building display-5 text-primary"></i>
								</div>
							</div>
						</div>
					</div>
					<!-- Job Roles -->
					<div class="col-lg-3 col-md-6">
						<div class="card shadow-sm dashboard-card">
							<div class="card-body">
								<div class="d-flex justify-content-between align-items-center">
									<div>
										<h6 class="text-muted">Job Roles</h6>
										<h2 class="fw-bold"><%=jobRoleCount%></h2>
									</div>
									<i class="bi bi-briefcase display-5 text-success"></i>
								</div>
							</div>
						</div>
					</div>
					<!-- Specializations -->
					<div class="col-lg-3 col-md-6">
						<div class="card shadow-sm dashboard-card">
							<div class="card-body">
								<div class="d-flex justify-content-between align-items-center">
									<div>
										<h6 class="text-muted">Specializations</h6>
										<h2 class="fw-bold"><%=specializationCount%></h2>
									</div>
									<i class="bi bi-journal-bookmark display-5 text-warning"></i>
								</div>
							</div>
						</div>
					</div>
					<!-- Users -->
					<div class="col-lg-3 col-md-6">
						<div class="card shadow-sm dashboard-card">
							<div class="card-body">
								<div class="d-flex justify-content-between align-items-center">
									<div>
										<h6 class="text-muted">Users</h6>
										<h2 class="fw-bold"><%=userCount%></h2>
									</div>
									<i class="bi bi-people display-5 text-danger"></i>
								</div>
							</div>
						</div>
					</div>
				</div>
				<!-- Recent Activities -->
				<div class="row mt-5">
					<div class="col-lg-8">
						<div class="card shadow-sm">
							<div class="card-header bg-white">
								<h5 class="mb-0">Recent Activities</h5>
							</div>
							<div class="card-body p-0">
								<table class="table table-hover mb-0">
									<thead class="table-light">
										<tr>
											<th>Date</th>
											<th>Module</th>
											<th>Action</th>
											<th>Status</th>
										</tr>
									</thead>
									<tbody>
										<tr>
											<td>Live</td>
											<td>Companies</td>
											<td>Total Companies Available</td>
											<td><span class="badge bg-primary"> <%=companyCount%>
											</span></td>
										</tr>
										<tr>
											<td>Live</td>
											<td>Job Roles</td>
											<td>Total Job Roles Available</td>
											<td><span class="badge bg-success"> <%=jobRoleCount%>
											</span></td>
										</tr>
										<tr>
											<td>Live</td>
											<td>Specializations</td>
											<td>Total Specializations</td>
											<td><span class="badge bg-warning text-dark"> <%=specializationCount%>
											</span></td>
										</tr>
										<tr>
											<td>Live</td>
											<td>Users</td>
											<td>Registered Users</td>
											<td><span class="badge bg-danger"> <%=userCount%>
											</span></td>
										</tr>
									</tbody>
								</table>
							</div>
						</div>
					</div>
					<div class="col-lg-4">
						<div class="card shadow-sm">
							<div class="card-header bg-white">
								<h5 class="mb-0">System Information</h5>
							</div>
							<div class="card-body">
								<p>
									<strong>Project :</strong> Job Guidance System
								</p>
								<p>
									<strong>Version :</strong> 1.0
								</p>
								<p>
									<strong>Framework :</strong> JSP • Servlet • JDBC
								</p>
								<p>
									<strong>Database :</strong> PostgresSQL
								</p>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
</div>
<%@ include file="/includes/footer.jsp"%>