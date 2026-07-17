<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Register | Job Guidance System</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
	rel="stylesheet">
<style>
body {
	background: #f5f7fb;
}

.register-card {
	border: none;
	border-radius: 15px;
	box-shadow: 0 8px 25px rgba(0, 0, 0, .08);
}

.brand {
	font-weight: bold;
	color: #0d6efd;
}

.btn-primary {
	border-radius: 10px;
}

.form-control {
	border-radius: 10px;
}
</style>
</head>
<body>
	<div class="container">
		<div class="row justify-content-center align-items-center vh-100">
			<div class="col-md-6 col-lg-5">
				<div class="card register-card">
					<div class="card-body p-4">
						<div class="text-center mb-4">
							<h2 class="brand">
								<i class="bi bi-briefcase"></i> Job Guidance System
							</h2>
							<p class="text-muted">Create your account</p>
						</div>
						<% String error = (String) request.getAttribute("error"); %>
						<% if(error != null){ %>
						<div class="alert alert-danger">
							<%= error %>
						</div>
						<% } %>
						<form action="<%=request.getContextPath() %>/auth/register"
							method="post">
							<div class="mb-3">
								<label class="form-label">First Name</label> <input type="text"
									name="firstName" class="form-control" required>
							</div>
							<div class="mb-3">
								<label class="form-label">Last Name</label> <input type="text"
									name="lastName" class="form-control" required>
							</div>
							<div class="mb-3">
								<label class="form-label">Email</label> <input type="email"
									name="email" class="form-control" required>
							</div>
							<div class="mb-3">
								<label class="form-label">Password</label> <input
									type="password" name="password" class="form-control" required>
							</div>
							<div class="d-grid">
								<button class="btn btn-primary">
									<i class="bi bi-person-plus-fill"></i> Register
								</button>
							</div>
						</form>
						<hr>
						<div class="text-center">
							Already have an account? <a
								href="<%=request.getContextPath() %>/auth/login"> Login </a>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>