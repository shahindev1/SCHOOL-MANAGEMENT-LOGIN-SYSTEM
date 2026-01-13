<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">

<!-- Browser tab title -->
<title>Green Valley School | Login</title>

<!-- CSS link -->
<link rel="stylesheet" href="./css/login.css">
</head>

<body>

<div class="login-container">

    <h1>Green Valley School</h1>
    <p class="subtitle">School Management System</p>

    <form action="loginProcess.jsp" method="post">
        <h2>Login</h2>

        <label>Username</label>
        <input type="text" name="username" placeholder="Enter your username" required>

        <label>Password</label>
        <input type="password" name="password" placeholder="Enter your password" required>

        <input type="submit" value="Login">
    </form>

    <p class="footer-text">
        Authorized users only.  
        Please contact the administrator if you face login issues.
    </p>

</div>

</body>
</html>
