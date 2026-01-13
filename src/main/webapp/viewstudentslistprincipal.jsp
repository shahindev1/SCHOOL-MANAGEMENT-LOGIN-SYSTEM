<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, db.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Green Valley School | Students List</title>
<link rel="stylesheet" href="./css/studentdashboard.css">
</head>
<body>

<div class="dashboard-container">
    <h1>Green Valley School</h1>
    <p class="subtitle">Students List (Class-wise)</p>

    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Class</th>
            <th>Address</th>
        </tr>

        <%
            try {
                Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(
                    "SELECT student_id, name, class, address FROM students ORDER BY class"
                );
                ResultSet rs = ps.executeQuery();

                while (rs.next()) {
        %>
        <tr>
            <td><%= rs.getInt("student_id") %></td>
            <td><%= rs.getString("name") %></td>
            <td><%= rs.getString("class") %></td>
            <td><%= rs.getString("address") %></td>
        </tr>
        <%
                }
                rs.close();
                ps.close();
                con.close();
            } catch(Exception e) {
                out.println("<tr><td colspan='4'>Error: " + e.getMessage() + "</td></tr>");
            }
        %>
    </table>

    <a href="principal.jsp" class="logout">⬅Back to Dashboard</a>
</div>

</body>
</html>
