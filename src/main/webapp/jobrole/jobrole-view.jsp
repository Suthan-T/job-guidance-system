<%@page import="com.job.model.JobRoles"%>

<%JobRoles jobRole =(JobRoles) request.getAttribute("jobRole");%>

<!DOCTYPE html>
<html>
<head>
    <title>View Job Role</title>
</head>

<body>

	<h2>Job Role Details</h2>

	<p>ID : <%=jobRole.getId()%></p>
	<p>Company ID : <%=jobRole.getCid()%></p>
	<p>Title : <%=jobRole.getTitle()%></p>
	<p>Description : <%=jobRole.getDescription()%></p>
	<p>Industry : <%=jobRole.getIndustry()%></p>
	<p>Location : <%=jobRole.getLocation()%></p>
	<br>

	<a href="<%=request.getContextPath()%>/jobrole/list">
    	Back
	</a>

</body>
</html>