<%@page import="java.util.List"%>
<%@page import="com.job.model.JobSpecialization"%>

<%List<JobSpecialization> jobSpecializations =(List<JobSpecialization>) request.getAttribute("jobSpecializations");%>

<!DOCTYPE html>
<html>
<head>
    <title>Job Specializations</title>
</head>
<body>
	<h2>Job Specialization List</h2>
	<a href="<%=request.getContextPath()%>/jobspecialization/jobspecialization-form.jsp">
    	Add New Job Specialization
	</a>
	<br><br>

	<table border="1">
	<tr>
    	<th>ID</th>
    	<th>Job ID</th>
    	<th>Experience</th>
    	<th>Responsibilities</th>
    	<th>Salary Range</th>
    	<th>Action</th>
	</tr>

	<%for(JobSpecialization jobSpecialization : jobSpecializations){%>
	<tr>
    	<td><%=jobSpecialization.getId()%></td>
    	<td><%=jobSpecialization.getJid()%></td>
    	<td><%=jobSpecialization.getExperience()%></td>
    	<td><%=jobSpecialization.getResponsibilities()%></td>
    	<td><%=jobSpecialization.getSalary()%></td>
    	<td>
       		<a href="<%=request.getContextPath()%>/jobspecialization/view?id=<%=jobSpecialization.getId()%>">
            	View
        	</a>|
        	<a href="<%=request.getContextPath()%>/jobspecialization/delete?id=<%=jobSpecialization.getId()%>">
           	 	Delete
        	</a>
    	</td>
	</tr>

	<%}%>
	</table>
</body>
</html>