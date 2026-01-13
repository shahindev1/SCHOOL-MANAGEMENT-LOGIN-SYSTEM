<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, db.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Green Valley School | My Profile</title>
<link rel="stylesheet" href="./css/dashboard.css">
</head>
<body>

<div class="dashboard-container">
    <h1>My Profile</h1>
    <p class="subtitle">Student Information</p>

<%
    // Get student ID from session
    Integer studentId = (Integer) session.getAttribute("uid");
    if(studentId == null){
        out.println("<p>Error: You are not logged in!</p>");
    } else {
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            con = DBConnection.getConnection();
            ps = con.prepareStatement(
                "SELECT u.username, s.name, s.age, s.class, s.address " +
                "FROM students s JOIN users u ON s.student_id = u.user_id " +
                "WHERE s.student_id=?"
            );
            ps.setInt(1, studentId);
            rs = ps.executeQuery();

            if (rs.next()) {
%>
    <table>
        <tr><th>Field</th><th>Information</th></tr>
        <tr><td>Username</td><td><%= rs.getString("username") %></td></tr>
        <tr><td>Name</td><td><%= rs.getString("name") %></td></tr>
        <tr><td>Age</td><td><%= rs.getInt("age") %></td></tr>
        <tr><td>Class</td><td><%= rs.getString("class") %></td></tr>
        <tr><td>Address</td><td><%= rs.getString("address") %></td></tr>
    </table>
<%
            } else {
%>
    <p>No profile found!</p>
<%
            }
        } catch(Exception e){
            out.println("<p>Error: " + e.getMessage() + "</p>");
        } finally {
            if(rs != null) rs.close();
            if(ps != null) ps.close();
            if(con != null) con.close();
        }
    }
%>

<br>
<a href="student.jsp" class="back">⬅ Back to Dashboard</a>
</div>

</body>
</html>
