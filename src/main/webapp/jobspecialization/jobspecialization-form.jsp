<%@ page contentType="text/html;charset=UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>Add Job Specialization</title>
</head>
<body>

    <h2>Add Job Specialization</h2>
    <form action="<%=request.getContextPath()%>/jobspecialization/add" method="post">
        Job ID<input type="number" name="jobId" required><br><br>
        Experience<input type="text" name="experience" required><br><br>
        Responsibilities<input type="text" name="responsibilities" required><br><br>
        Salary Range<input type="text" name="salary" required><br><br>
        <button type="submit">
            Save Job Specialization
        </button>
    </form>
    <br>
    <a href="<%=request.getContextPath()%>/jobspecialization/list">
        Back to List
    </a>
</body>
</html>