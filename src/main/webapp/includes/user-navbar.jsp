<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<nav class="navbar navbar-expand-lg navbar-dark bg-primary shadow-sm">
	<div class="container-fluid">
		<a class="navbar-brand fw-bold"
			href="<%=request.getContextPath()%>/user/dashboard"> <i
			class="bi bi-mortarboard-fill"></i> Job Guidance System
		</a>
		<button class="navbar-toggler" type="button" data-bs-toggle="collapse"
			data-bs-target="#navbarUser">
			<span class="navbar-toggler-icon"></span>
		</button>
		<div class="collapse navbar-collapse" id="navbarUser">
			<ul class="navbar-nav ms-auto align-items-center">
				<li class="nav-item me-3"><span class="navbar-text text-white">
						<i class="bi bi-person-circle"></i> Welcome, <strong> <%=session.getAttribute("userName") != null ? session.getAttribute("userName") : "User"%>
					</strong>
				</span></li>
				<li class="nav-item"><a class="btn btn-light"
					href="<%=request.getContextPath()%>/auth/logout"> <i
						class="bi bi-box-arrow-right"></i> Logout
				</a></li>
			</ul>
		</div>
	</div>
</nav>