<%@ page contentType="text/html;charset=UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>Add Job Role</title>
</head>
<body>

    <h2>Add Job Role</h2>

    <form action="<%=request.getContextPath()%>/jobrole/add" method="post">

        Company ID:<input type="number" name="companyId" required><br><br>
        Job Title:<input type="text" name="title" required><br><br>
        Description:<input type="text" name="description" required><br><br>
        Industry:<input type="text" name="industry" required><br><br>
        Location:<input type="text" name="location" required><br><br>
        <button type="submit">
            Save Job Role
        </button>

    </form>
    <br>
    <a href="<%=request.getContextPath()%>/jobrole/list">
        Back to List
    </a>

</body>
</html>