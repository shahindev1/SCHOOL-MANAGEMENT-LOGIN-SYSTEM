<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Green Valley School | Add Teacher</title>
<link rel="stylesheet" href="./css/Addteachers.css">
</head>
<body>

<div class="dashboard-container">
    <h1>Green Valley School</h1>
    <p class="subtitle">Add New Teacher</p>

    <form action="addTeacherProcess.jsp" method="post">
        <label>Username:</label>
        <input type="text" name="username" placeholder="Enter username" required>

        <label>Password:</label>
        <input type="password" name="password" placeholder="Enter password" required>

        <label>Teacher Name:</label>
        <input type="text" name="name" placeholder="Enter full name" required>

        <label>Class Assigned:</label>
        <input type="text" name="classAssigned" placeholder="Enter class assigned" required>

        <input type="submit" value="Add Teacher">
    </form>

    <a href="principal.jsp" class="back">⬅ Back to Dashboard</a>
</div>

</body>
</html>
