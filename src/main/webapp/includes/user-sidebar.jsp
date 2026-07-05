<div class="sidebar d-flex flex-column">
	<div class="sidebar-header">
		<h4>
			<i class="bi bi-person-workspace"></i> User Panel
		</h4>
	</div>
	<ul class="nav flex-column mt-3">
		<li class="nav-item"><a class="nav-link"
			href="<%=request.getContextPath()%>/user/dashboard"> <i
				class="bi bi-house-door"></i> Dashboard
		</a></li>
		<li class="nav-item"><a class="nav-link"
			href="<%=request.getContextPath()%>/company/list?view=user"> <i
				class="bi bi-buildings"></i> Companies
		</a></li>
		<li class="nav-item"><a class="nav-link"
			href="<%=request.getContextPath()%>/jobrole/list?view=user"> <i
				class="bi bi-briefcase"></i> Job Roles
		</a></li>
		<li class="nav-item"><a class="nav-link"
			href="<%=request.getContextPath()%>/jobspecialization/list?view=user">
				<i class="bi bi-journal-bookmark"></i> Specializations
		</a></li>
	</ul>
</div>