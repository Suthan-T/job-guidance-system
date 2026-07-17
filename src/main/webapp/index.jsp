<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ include file="/includes/header.jsp"%>
<%@ include file="/includes/navbar.jsp"%>
<!-- Hero Section -->
<section class="hero bg-light py-5">
	<div class="container">
		<!-- Heading -->
		<div class="text-center mb-5">
			<h1 class="display-5 fw-bold">Find Your Dream Career</h1>
			<p class="lead text-muted mt-3">Explore companies, job roles,
				required skills, and career opportunities all in one place.</p>
		</div>
		<!-- Search -->
		<div class="row justify-content-center mb-5">
			<div class="col-lg-8">
				<div class="card shadow-sm">
					<div class="card-body">
						<h4 class="text-center mb-4">Search Career</h4>
						<form>
							<div class="input-group input-group-lg">
								<input type="text" class="form-control"
									placeholder="Search Company, Job Role or Skill">
								<button class="btn btn-success">Search</button>
							</div>
						</form>
					</div>
				</div>
			</div>
		</div>
		<!-- Action Buttons -->
		<div class="text-center">
			<a href="<%=request.getContextPath()%>/auth/login.jsp"
				class="btn btn-primary btn-lg me-3"> Browse Companies </a> <a
				href="<%=request.getContextPath()%>/auth/login.jsp"
				class="btn btn-outline-primary btn-lg"> Explore Jobs </a>
		</div>
	</div>
</section>
<!-- Features -->
<section class="py-5">
	<div class="container">
		<div class="text-center mb-5">
			<h2>Our Services</h2>
			<p class="text-muted">Everything you need to plan your career.</p>
		</div>
		<div class="row g-4">
			<div class="col-md-4">
				<div class="card shadow-sm h-100">
					<div class="card-body text-center">
						<i class="bi bi-building text-primary display-4"></i>
						<h4 class="mt-3">Companies</h4>
						<p>View top companies with complete information.</p>
					</div>
				</div>
			</div>
			<div class="col-md-4">
				<div class="card shadow-sm h-100">
					<div class="card-body text-center">
						<i class="bi bi-briefcase text-success display-4"></i>
						<h4 class="mt-3">Job Roles</h4>
						<p>Discover available job roles and requirements.</p>
					</div>
				</div>
			</div>
			<div class="col-md-4">
				<div class="card shadow-sm h-100">
					<div class="card-body text-center">
						<i class="bi bi-journal-bookmark-fill text-warning display-4"></i>
						<h4 class="mt-3">Specializations</h4>
						<p>Learn the skills needed for each job role.</p>
					</div>
				</div>
			</div>
		</div>
	</div>
</section>
<!-- Latest Companies -->
<!-- Career Steps -->
<section class="py-5">
	<div class="container">
		<div class="text-center mb-5">
			<h2>Career Guidance Process</h2>
		</div>
		<div class="row text-center">
			<div class="col-md-3">
				<h1 class="text-primary">1</h1>
				<h5>Select Company</h5>
			</div>
			<div class="col-md-3">
				<h1 class="text-success">2</h1>
				<h5>Choose Job Role</h5>
			</div>
			<div class="col-md-3">
				<h1 class="text-warning">3</h1>
				<h5>View Skills</h5>
			</div>
			<div class="col-md-3">
				<h1 class="text-danger">4</h1>
				<h5>Start Learning</h5>
			</div>
		</div>
	</div>
</section>
<%@ include file="/includes/footer.jsp"%>