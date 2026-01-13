<%@ page import="java.sql.*, db.DBConnection" %>
<%@ page session="true" %>
<%
    String username = request.getParameter("username");
    String password = request.getParameter("password");

    try {
        Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(
            "SELECT user_id FROM users WHERE username=? AND password=? AND role='STUDENT'"
        );
        ps.setString(1, username);
        ps.setString(2, password);
        ResultSet rs = ps.executeQuery();

        if(rs.next()) {
            // Student found, store user_id in session
            int uid = rs.getInt("user_id");
            session.setAttribute("uid", uid);
            response.sendRedirect("studentDashboard.jsp"); // redirect to dashboard
        } else {
            out.println("<p style='color:red;'>Invalid username or password</p>");
            out.println("<a href='studentLogin.jsp'>Try Again</a>");
        }

        rs.close();
        ps.close();
        con.close();
    } catch(Exception e){
        out.println("Error: " + e.getMessage());
    }
%>
