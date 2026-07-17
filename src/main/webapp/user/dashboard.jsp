<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ include file="/includes/header.jsp"%>
<%@ include file="/includes/user-navbar.jsp"%>
<link rel="stylesheet"
	href="<%=request.getContextPath()%>/assets/css/admin.css">
<div class="container-fluid">
	<div class="row">
		<!-- Sidebar -->
		<div class="col-md-2 p-0">
			<%@ include file="/includes/user-sidebar.jsp"%>
		</div>
		<!-- Content -->
		<div class="col-md-10 dashboard-content">
			<div class="p-4">
				<h2 class="fw-bold">
					<%
					String userName = (String) session.getAttribute("userName");

					if (userName == null) {
						userName = "Yaaru??";
					}
					%>
					Welcome,
					<%="Nanba " + userName%>👋
				</h2>
				<p class="text-muted">Explore companies, job roles and career
					specializations.</p>
				<hr>
				<!-- Quick Actions -->
				<div class="row g-4">
					<div class="col-lg-4">
						<div class="card shadow-sm dashboard-card h-100">
							<div class="card-body text-center">
								<i class="bi bi-buildings display-3 text-primary"></i>
								<h4 class="mt-3">Companies</h4>
								<p>Browse top companies.</p>
								<a href="<%=request.getContextPath()%>/company/list?view=user"
									class="btn btn-primary"> View Companies </a>
							</div>
						</div>
					</div>
					<div class="col-lg-4">
						<div class="card shadow-sm dashboard-card h-100">
							<div class="card-body text-center">
								<i class="bi bi-briefcase display-3 text-success"></i>
								<h4 class="mt-3">Job Roles</h4>
								<p>Explore available job roles.</p>
								<a href="<%=request.getContextPath()%>/jobrole/list?view=user"
									class="btn btn-success"> View Job Roles </a>
							</div>
						</div>
					</div>
					<div class="col-lg-4">
						<div class="card shadow-sm dashboard-card h-100">
							<div class="card-body text-center">
								<i class="bi bi-journal-bookmark-fill display-3 text-warning"></i>
								<h4 class="mt-3">Specializations</h4>
								<p>View required skills and specializations.</p>
								<a
									href="<%=request.getContextPath()%>/jobspecialization/list?view=user"
									class="btn btn-warning text-white"> View Specializations </a>
							</div>
						</div>
					</div>
				</div>
				<!-- Career Journey -->
				<div class="card shadow-sm mt-5">
					<div class="card-header bg-white">
						<h4 class="mb-0">Career Journey</h4>
					</div>
					<div class="card-body">
						<div class="row text-center">
							<div class="col-md-3">
								<i class="bi bi-building display-5 text-primary"></i>
								<h5 class="mt-3">Select Company</h5>
							</div>
							<div class="col-md-3">
								<i class="bi bi-briefcase display-5 text-success"></i>
								<h5 class="mt-3">Choose Job Role</h5>
							</div>
							<div class="col-md-3">
								<i class="bi bi-journal-bookmark-fill display-5 text-warning"></i>
								<h5 class="mt-3">Learn Skills</h5>
							</div>
							<div class="col-md-3">
								<i class="bi bi-trophy display-5 text-danger"></i>
								<h5 class="mt-3">Get Your Dream Job</h5>
							</div>
						</div>
					</div>
				</div>
				<!-- Tips -->
				<div class="card shadow-sm mt-4">
					<div class="card-header bg-white">
						<h4 class="mb-0">Career Tips</h4>
					</div>
					<div class="card-body">
						<ul>
							<li>Keep your resume updated.</li>
							<li>Practice aptitude and coding regularly.</li>
							<li>Build projects and maintain GitHub.</li>
							<li>Learn communication and interview skills.</li>
							<li>Stay consistent with learning.</li>
						</ul>
					</div>
				</div>
			</div>
		</div>
	</div>
</div>
<%@ include file="/includes/footer.jsp"%>