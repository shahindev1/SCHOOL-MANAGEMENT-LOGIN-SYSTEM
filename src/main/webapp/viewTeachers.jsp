<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*,db.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Green Valley School | Teachers List</title>
<link rel="stylesheet" href="./css/viewteachers.css">
</head>
<body>

<div class="dashboard-container">
    <h1>Green Valley School</h1>
    <p class="subtitle">Teachers List</p>

    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Class</th>
        </tr>

        <%
            try {
                Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(
                    "SELECT t.teacher_id, t.name, t.class_assigned FROM teachers t"
                );
                ResultSet rs = ps.executeQuery();

                while (rs.next()) {
        %>
        <tr>
            <td><%= rs.getInt("teacher_id") %></td>
            <td><%= rs.getString("name") %></td>
            <td><%= rs.getString("class_assigned") %></td>
        </tr>
        <%
                }
                rs.close();
                ps.close();
                con.close();
            } catch(Exception e) {
                out.println("<tr><td colspan='3'>Error: " + e.getMessage() + "</td></tr>");
            }
        %>
    </table>

    <a href="principal.jsp" class="back">⬅ Back to Dashboard</a>
</div>

</body>
</html>
