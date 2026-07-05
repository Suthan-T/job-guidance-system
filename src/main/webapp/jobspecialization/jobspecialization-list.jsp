<%@ page contentType="text/html;charset=UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.job.model.JobSpecialization"%>
<%@ include file="/includes/header.jsp"%>
<%@ include file="/includes/admin-navbar.jsp"%>
<link rel="stylesheet"
	href="<%=request.getContextPath()%>/assets/css/admin.css">
<%
List<JobSpecialization> jobSpecializations = (List<JobSpecialization>) request.getAttribute("jobSpecializations");
%>
<div class="container-fluid">
	<div class="row">
		<!-- Sidebar -->
		<div class="col-md-2 p-0">
			<%@ include file="/includes/admin-sidebar.jsp"%>
		</div>
		<!-- Main Content -->
		<div class="col-md-10">
			<div class="container-fluid py-4">
				<!-- Heading -->
				<div class="d-flex justify-content-between align-items-center mb-4">
					<div>
						<h2 class="fw-bold">
							<i class="bi bi-diagram-3-fill text-primary"></i> Job
							Specializations
						</h2>
						<p class="text-muted mb-0">Manage all job specialization
							details.</p>
					</div>
					<a href="<%=request.getContextPath()%>/jobspecialization/add"
						class="btn btn-success"> <i class="bi bi-plus-circle"></i> Add
						Specialization
					</a>
				</div>
				<!-- Search -->
				<div class="card shadow-sm mb-4">
					<div class="card-body">
						<input type="text" id="searchInput" class="form-control"
							placeholder="Search specialization...">
					</div>
				</div>
				<!-- Table -->
				<div class="card shadow-sm">
					<div class="card-body">
						<div class="card-header">
							<h5 class="mb-0">JobSpecialization List</h5>
						</div>
						<div class="table-responsive">
							<table class="table table-hover align-middle"
								id="specializationTable">
								<thead class="table-light">
									<tr>
										<th style="width: 70px;">ID</th>
										<th>Job Role</th>
										<th>Experience</th>
										<th>Salary</th>
										<th style="width: 170px;" class="text-center">Actions</th>
									</tr>
								</thead>
								<tbody>
									<%
									if (jobSpecializations != null && !jobSpecializations.isEmpty()) {

										for (JobSpecialization job : jobSpecializations) {
									%>
									<tr>
										<td><%=jobSpecializations.indexOf(job) + 1%></td>
										<td><span class="badge bg-primary"> <%=job.getJobTitle()%>
										</span></td>
										<td><%=job.getExperience()%></td>
										<td><span class="badge bg-success"> <%=job.getSalary()%>
										</span></td>
										<td class="text-center">
											<div class="d-flex justify-content-center gap-2">
												<a
													href="<%=request.getContextPath()%>/jobspecialization/view?id=<%=job.getId()%>"
													class="btn btn-info btn-sm text-white" title="View"> <i
													class="bi bi-eye"></i>
												</a> <a
													href="<%=request.getContextPath()%>/jobspecialization/edit?id=<%=job.getId()%>"
													class="btn btn-warning btn-sm" title="Edit"> <i
													class="bi bi-pencil"></i>
												</a> <a
													href="<%=request.getContextPath()%>/jobspecialization/delete?id=<%=job.getId()%>"
													class="btn btn-danger btn-sm"
													onclick="return confirm('Delete this specialization?')"
													title="Delete"> <i class="bi bi-trash"></i>
												</a>
											</div>
										</td>
									</tr>
									<%
									}
									} else {
									%>
									<tr>
										<td colspan="5" class="text-center py-5 text-muted"><i
											class="bi bi-inbox fs-1"></i> <br> <br> No Job
											Specializations Found</td>
									</tr>
									<%
									}
									%>
								</tbody>
							</table>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
</div>
<script>
	const search = document.getElementById("searchInput");

	search.addEventListener("keyup", function() {

		let filter = this.value.toLowerCase();

		document.querySelectorAll("#specializationTable tbody tr").forEach(
				function(row) {

					row.style.display = row.innerText.toLowerCase().includes(
							filter) ? "" : "none";

				});

	});
</script>
<%@ include file="/includes/footer.jsp"%>