<%@ page import="java.sql.*, db.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Adding Student</title>
<link rel="stylesheet" href="./css/Addteachers.css">
</head>
<body>

<div class="dashboard-container">
<%
    // 1️⃣ Get data from AddStudent.jsp form
    String username = request.getParameter("username"); // you can add a username field in your form or generate one
    String name = request.getParameter("name");
    int age = Integer.parseInt(request.getParameter("age"));
    String sclass = request.getParameter("class");
    String address = request.getParameter("address");

    try {
        // 2️⃣ Connect to DB
        Connection con = DBConnection.getConnection();

        // 3️⃣ Insert into users table first
        PreparedStatement ps1 = con.prepareStatement(
            "INSERT INTO users(username, password, role) VALUES(?, ?, ?)",
            Statement.RETURN_GENERATED_KEYS
        );
        ps1.setString(1, username); // from form or auto-generate
        ps1.setString(2, "student123"); // default password
        ps1.setString(3, "STUDENT");
        ps1.executeUpdate();

        ResultSet rs = ps1.getGeneratedKeys();
        int studentId = 0;
        if(rs.next()) {
            studentId = rs.getInt(1); // get the generated user_id
        }

        // 4️⃣ Insert into students table
        PreparedStatement ps2 = con.prepareStatement(
            "INSERT INTO students(student_id, name, age, class, address) VALUES(?, ?, ?, ?, ?)"
        );
        ps2.setInt(1, studentId);
        ps2.setString(2, name);
        ps2.setInt(3, age);
        ps2.setString(4, sclass);
        ps2.setString(5, address);
        int i = ps2.executeUpdate();

        if(i > 0){
            out.println("<p>Student added successfully!</p>");
        } else {
            out.println("<p>Failed to add student.</p>");
        }

        // 5️⃣ Close resources
        ps1.close();
        ps2.close();
        con.close();

    } catch(Exception e){
        out.println("<p>Error: " + e.getMessage() + "</p>");
    }
    
%>

<a href="AddStudent.jsp" class="back">⬅ Add Another Student</a>
<a href="teacher.jsp" class="back">⬅ Back to Dashboard</a>
</div>

</body>
</html>
