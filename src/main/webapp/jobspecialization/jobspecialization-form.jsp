<%@ page contentType="text/html;charset=UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.job.model.JobRoles"%>
<%@page import="com.job.model.JobSpecialization"%>
<%@ include file="/includes/header.jsp"%>
<%@ include file="/includes/admin-navbar.jsp"%>
<link rel="stylesheet"
	href="<%=request.getContextPath()%>/assets/css/admin.css">
<%
JobSpecialization jobSpecialization = (JobSpecialization) request.getAttribute("jobSpecialization");

List<JobRoles> jobRoles = (List<JobRoles>) request.getAttribute("jobRoles");

boolean editMode = (jobSpecialization != null);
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
				<!-- Page Header -->
				<div class="mb-4">
					<h2 class="fw-bold">
						<i class="bi bi-diagram-3-fill"></i>
						<%=editMode ? "Edit Job Specialization" : "Add Job Specialization"%>
					</h2>
					<p class="text-muted">
						<%=editMode ? "Update specialization details." : "Create a new specialization."%>
					</p>
				</div>
				<!-- Card -->
				<div class="card shadow-sm">
					<div class="card-header">
						<h5 class="mb-0">Specialization Information</h5>
					</div>
					<div class="card-body">
						<form
							action="<%=request.getContextPath()%>/<%=editMode ? "jobspecialization/update" : "jobspecialization/add"%>"
							method="post">
							<%
							if (editMode) {
							%>
							<input type="hidden" name="id"
								value="<%=jobSpecialization.getId()%>">
							<%
							}
							%>
							<!-- Job Role -->
							<div class="mb-3">
								<label class="form-label"> Job Role </label> <select
									name="jobId" class="form-select" required>
									<option value="">Select Job Role</option>
									<%
									if (jobRoles != null) {

										for (JobRoles jobRole : jobRoles) {
									%>
									<option value="<%=jobRole.getId()%>"
										<%=editMode && jobSpecialization.getJid() == jobRole.getId() ? "selected" : ""%>>
										<%=jobRole.getTitle()%>
									</option>
									<%
									}

									}
									%>
								</select>
							</div>
							<!-- Experience -->
							<div class="mb-3">
								<label class="form-label"> Experience Level </label> <input
									type="text" name="experience" class="form-control"
									placeholder="Fresher / 2 Years / Senior"
									value="<%=editMode ? jobSpecialization.getExperience() : ""%>"
									required>
							</div>
							<!-- Responsibilities -->
							<div class="mb-3">
								<label class="form-label"> Responsibilities </label>
								<textarea name="responsibilities" rows="5" class="form-control"
									required><%=editMode ? jobSpecialization.getResponsibilities() : ""%></textarea>
							</div>
							<!-- Salary -->
							<div class="mb-4">
								<label class="form-label"> Salary Range </label> <input
									type="text" name="salary" class="form-control"
									placeholder="5 LPA - 8 LPA"
									value="<%=editMode ? jobSpecialization.getSalary() : ""%>">
							</div>
							<!-- Buttons -->
							<div class="d-flex justify-content-between">
								<a href="<%=request.getContextPath()%>/jobspecialization/list"
									class="btn btn-secondary"> <i class="bi bi-arrow-left"></i>
									Back
								</a>
								<button type="submit" class="btn btn-primary">
									<i
										class="<%=editMode ? "bi bi-pencil-square" : "bi bi-floppy"%>"></i>
									<%=editMode ? "Update Specialization" : "Save Specialization"%>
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