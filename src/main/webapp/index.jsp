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

</body>
</html>