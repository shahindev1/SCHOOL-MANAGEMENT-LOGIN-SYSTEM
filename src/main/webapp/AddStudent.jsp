<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Green Valley School | Add Student</title>
<link rel="stylesheet" href="./css/Addteachers.css">
</head>
<body>

<div class="dashboard-container">
    <h1>Green Valley School</h1>
    <p class="subtitle">Add New Student</p>

    <form action="AddStudentProcess.jsp" method="post">
        <!-- Username for the user table -->
        <label>Username:</label>
        <input type="text" name="username" placeholder="Enter username" required>

        <!-- Student info -->
        <label>Student Name:</label>
        <input type="text" name="name" placeholder="Enter full name" required>

        <label>Age:</label>
        <input type="number" name="age" placeholder="Enter age" required>

        <label>Class:</label>
        <input type="text" name="class" placeholder="Enter class" required>

        <label>Address:</label>
        <input type="text" name="address" placeholder="Enter address" required>

        <input type="submit" value="Add Student">
    </form>

    <a href="teacherDashboard.jsp" class="back">⬅ Back to Dashboard</a>
</div>

</body>
</html>
