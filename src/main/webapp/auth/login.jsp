<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Login | Job Guidance System</title>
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

.login-card {
	border: none;
	border-radius: 16px;
	box-shadow: 0 10px 30px rgba(0, 0, 0, .08);
}

.brand {
	color: #0d6efd;
	font-weight: bold;
}

.form-control {
	border-radius: 10px;
	height: 45px;
}

.btn-primary {
	border-radius: 10px;
	height: 45px;
}

a {
	text-decoration: none;
}
</style>
</head>

<body>
	<div class="container">
		<div class="row justify-content-center align-items-center vh-100">
			<div class="col-md-6 col-lg-5">
				<div class="card login-card">
					<div class="card-body p-4">
						<div class="text-center mb-4">
							<h2 class="brand">
								<i class="bi bi-briefcase"></i> Job Guidance System
							</h2>
							<p class="text-muted">Sign in to continue</p>
						</div>
						<!-- Registration Success -->
						<%String success = request.getParameter("success");

                    if ("registered".equals(success)) {
                    %>
						<div class="alert alert-success">Registration successful.
							Please login.</div>
						<%
                    }
                    %>
						<!-- Error Message -->
						<%
                    String error = (String) request.getAttribute("error");

                    if (error != null) {
                    %>
						<div class="alert alert-danger">
							<%=error%>
						</div>
						<%
                    }
                    %>
						<form action="<%=request.getContextPath() %>/auth/login"
							method="post">
							<div class="mb-3">
								<label class="form-label"> Email </label> <input type="email"
									name="email" class="form-control"
									placeholder="Enter your email" required>
							</div>
							<div class="mb-4">
								<label class="form-label"> Password </label> <input
									type="password" name="password" class="form-control"
									placeholder="Enter your password" required>
							</div>
							<div class="d-grid">
								<button type="submit" class="btn btn-primary">
									<i class="bi bi-box-arrow-in-right"></i> Login
								</button>
							</div>
						</form>
						<hr>
						<div class="text-center">
							Don't have an account? <a
								href="<%=request.getContextPath() %>/auth/register">
								Register </a>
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