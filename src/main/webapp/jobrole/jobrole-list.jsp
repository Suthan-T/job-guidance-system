<%@page import="java.util.List"%>
<%@page import="com.job.model.JobRoles"%>

<%List<JobRoles> jobRoles =(List<JobRoles>) request.getAttribute("jobRoles");%>

<!DOCTYPE html>
<html>
<head>
    <title>Job Roles</title>
</head>

<body>

<h2>Job Roles List</h2>

	<a href="<%=request.getContextPath()%>/jobrole/jobrole-form.jsp">
    	Add New Job Role
	</a>

	<br><br>

	<table border="1">
	<tr>
    	<th>ID</th>
    	<th>Company ID</th>
    	<th>Title</th>
    	<th>Description</th>
    	<th>Industry</th>
    	<th>Location</th>
    	<th>Action</th>
	</tr>

	<%for(JobRoles jobRole : jobRoles){%>

	<tr>
    	<td><%=jobRole.getId()%></td>
    	<td><%=jobRole.getCid()%></td>
	    <td><%=jobRole.getTitle()%></td>
    	<td><%=jobRole.getDescription()%></td>
    	<td><%=jobRole.getIndustry()%></td>
    	<td><%=jobRole.getLocation()%></td>
   		<td>
        	<a href="<%=request.getContextPath()%>/jobrole/view?id=<%=jobRole.getId()%>">
            	View
        	</a>|
        	<a href="<%=request.getContextPath()%>/jobrole/delete?id=<%=jobRole.getId()%>">
            	Delete
        	</a>
    	</td>
	</tr>
	<%}%>
</table>
</body>
</html>