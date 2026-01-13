<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%@ page import="java.sql.*,db.DBConnection" %>

<%
String u = request.getParameter("username");
String p = request.getParameter("password");

Connection con = DBConnection.getConnection();
PreparedStatement ps = con.prepareStatement(
    "SELECT * FROM users WHERE username=? AND password=? AND status='ACTIVE'"
);
ps.setString(1, u);
ps.setString(2, p);

ResultSet rs = ps.executeQuery();

if (rs.next()) {
    session.setAttribute("uid", rs.getInt("user_id"));
    session.setAttribute("role", rs.getString("role"));

    if (rs.getString("role").equals("PRINCIPAL"))
        response.sendRedirect("principal.jsp");
    else if (rs.getString("role").equals("TEACHER"))
        response.sendRedirect("teacher.jsp");
    else
        response.sendRedirect("student.jsp");
} else {
    out.println("Invalid Login");
}
%>

</body>
</html>