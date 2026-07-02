<%@ page contentType="text/html;charset=UTF-8"%>

<!DOCTYPE html>
<html>
<head>
	<title>Company Module</title>
</head>

<body>
	<h1>Job Guidance System</h1><hr>
	
	<a href="<%= request.getContextPath() %>/company/company-form.jsp">
		Add Company
	</a>

	<br><br>

	<a href="<%= request.getContextPath() %>/company/list">
		View Companies
	</a>
	
	<hr>

	<h2>Job Roles Module</h2>

	<a href="<%=request.getContextPath()%>/jobrole/jobrole-form.jsp">
    		Add Job Role
	</a>

	<br><br>

	<a href="<%=request.getContextPath()%>/jobrole/list">
    		View Job Roles
	</a>
	
	<hr>

	<h2>Job Specialization Module</h2>

	<a href="<%=request.getContextPath()%>/jobspecialization/jobspecialization-form.jsp">
    	Add Job Specialization
	</a>

	<br><br>

	<a href="<%=request.getContextPath()%>/jobspecialization/list">
    	View Job Specializations
	</a>
</body>
</html>