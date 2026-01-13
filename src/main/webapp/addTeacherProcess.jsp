<%@ page import="java.sql.*, db.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Adding Teacher</title>
<link rel="stylesheet" href="./css/Addteachers.css">
</head>
<body>

<div class="dashboard-container">
    <%
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String name = request.getParameter("name");
        String classAssigned = request.getParameter("classAssigned");

        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO teachers(username, password, name, class_assigned) VALUES(?, ?, ?, ?)"
            );
            ps.setString(1, username);
            ps.setString(2, password);
            ps.setString(3, name);
            ps.setString(4, classAssigned);

            int i = ps.executeUpdate();
            if(i > 0){
                out.println("<p>Teacher added successfully!</p>");
            } else {
                out.println("<p>Failed to add teacher.</p>");
            }

            ps.close();
            con.close();
        } catch(Exception e){
            out.println("<p>Error: " + e.getMessage() + "</p>");
        }
    %>

    <a href="addTeacher.jsp" class="back">⬅ Add Another Teacher</a>
    <a href="principal.jsp" class="back">⬅ Back to Dashboard</a>
</div>

</body>
</html>
