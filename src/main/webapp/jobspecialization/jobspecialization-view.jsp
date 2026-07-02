<%@page import="com.job.model.JobSpecialization"%>

<%JobSpecialization jobSpecialization = (JobSpecialization) request.getAttribute("jobSpecialization");%>

<!DOCTYPE html>
<html>
<head>
    <title>View Job Specialization</title>
</head>

<body>
	<h2>Job Specialization Details</h2>

	<p>ID : <%=jobSpecialization.getId()%></p>
	<p>Job ID : <%=jobSpecialization.getJid()%></p>
	<p>Experience : <%=jobSpecialization.getExperience()%></p>
	<p>Responsibilities : <%=jobSpecialization.getResponsibilities()%></p>
	<p>Salary Range : <%=jobSpecialization.getSalary()%></p>
	<br>

	<a href="<%=request.getContextPath()%>/jobspecialization/list">
    	Back
	</a>
</body>
</html>