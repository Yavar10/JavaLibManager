<%@ page import="java.sql.*" %>
<%@ include file="../db.jsp" %>

<!DOCTYPE html>
<html>
<head>
<title>Add Student</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background: #111;
        color: white;
        margin: 0;
        padding: 0;

        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }

    .add-box {
        background: #1f1f1f;
        padding: 30px;
        width: 380px;
        border-radius: 12px;
        box-shadow: 0 0 12px rgba(255,255,255,0.12);
    }

    h2 {
        text-align: center;
        margin-bottom: 20px;
    }

    input[type="text"],
    input[type="number"],
    input[type="email"],
    input[type="password"] {
        width: 100%;
        padding: 10px;
        margin: 8px 0 18px 0;

        border: none;
        border-radius: 8px;
        outline: none;

        background: #2d2d2d;
        color: white;
    }

    input[type="submit"] {
        width: 100%;
        padding: 12px;
        background: #4a90e2;

        border: none;
        border-radius: 8px;

        color: white;
        font-size: 16px;
        cursor: pointer;

        transition: 0.2s;
    }

    input[type="submit"]:hover {
        background: #3a78c2;
    }

    .msg {
        margin-top: 15px;
        text-align: center;
    }
</style>

</head>

<body>

<div class="add-box">
    <h2>Add Student</h2>

    <form method="post">

        Library ID:
        <input type="number" name="library_id">

        First Name:
        <input type="text" name="first_name">

        Last Name:
        <input type="text" name="last_name">

        Email:
        <input type="email" name="email">

        Phone Number:
        <input type="text" name="phone_no">

        Password:
        <input type="password" name="password">

        Address:
        <input type="text" name="address">

        <input type="submit" value="Add Student">
    </form>

    <%
    if ("POST".equalsIgnoreCase(request.getMethod())) {

        try {
            String sql = "INSERT INTO kiet_student (" +
                            "library_id, first_name, last_name, email, password, " +
                            "role, phone_no, address" +
                         ") VALUES (?, ?, ?, ?, ?, 'USER', ?, ?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, Integer.parseInt(request.getParameter("library_id")));
            ps.setString(2, request.getParameter("first_name"));
            ps.setString(3, request.getParameter("last_name"));
            ps.setString(4, request.getParameter("email"));
            ps.setString(5, request.getParameter("password"));
            ps.setString(6, request.getParameter("phone_no"));
            ps.setString(7, request.getParameter("address"));

            int rows = ps.executeUpdate();

            if (rows > 0) {
                out.println("<p class='msg' style='color:lightgreen;'>Student Added Successfully</p>");
            } else {
                out.println("<p class='msg' style='color:red;'>Insert Failed</p>");
            }

        } catch (Exception e) {
            out.println("<p class='msg' style='color:red;'>Error: " + e.getMessage() + "</p>");
            e.printStackTrace();
        }
    }
    %>

</div>

</body>
</html>
