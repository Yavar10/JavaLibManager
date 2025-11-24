<%@ page import="java.sql.*" %>
<%@ include file="../db.jsp" %>

<%
if(session.getAttribute("admin") == null){
    response.sendRedirect("adminLogin.jsp");
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Edit Student</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background: #111;
        color: white;
        margin: 0;
        padding: 0;

        display: flex;
        flex-direction: column;
        align-items: center;
        padding-top: 40px;
    }

    h2 {
        margin-bottom: 20px;
    }

    .box {
        background: #1f1f1f;
        padding: 25px;
        width: 420px;
        border-radius: 12px;
        margin-bottom: 25px;
        box-shadow: 0 0 10px rgba(255,255,255,0.12);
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

        border: none;
        border-radius: 8px;

        background: #4a90e2;
        color: white;
        font-size: 16px;
        cursor: pointer;

        transition: 0.2s;
    }

    input[type="submit"]:hover {
        background: #3a78c2;
    }

    .msg {
        margin-top: 10px;
        text-align: center;
    }
</style>

</head>
<body>

<h2>Edit Student</h2>

<!-- FETCH FORM -->
<div class="box">
<form method="post">
    Enter Library ID:
    <input type="number" name="library_id">
    <input type="submit" value="Fetch Details">
</form>
</div>

<%
/* -------- FETCH STUDENT DETAILS -------- */
if(request.getMethod().equals("POST") && request.getParameter("first_name") == null){

    int lid = Integer.parseInt(request.getParameter("library_id"));

    PreparedStatement ps = con.prepareStatement(
        "SELECT library_id, first_name, last_name, email, phone_no, password, address " +
        "FROM kiet_student WHERE library_id=?"
    );

    ps.setInt(1, lid);
    ResultSet rs = ps.executeQuery();

    if(rs.next()){
%>

<!-- UPDATE FORM -->
<div class="box">
<form method="post">

<input type="hidden" name="library_id" value="<%= lid %>">

First Name:
<input type="text" name="first_name" value="<%= rs.getString("first_name") %>">

Last Name:
<input type="text" name="last_name" value="<%= rs.getString("last_name") %>">

Email:
<input type="text" name="email" value="<%= rs.getString("email") %>">

Phone Number:
<input type="text" name="phone_no" value="<%= rs.getString("phone_no") %>">

Password:
<input type="text" name="password" value="<%= rs.getString("password") %>">

Address:
<input type="text" name="address" value="<%= rs.getString("address") %>">

<input type="submit" value="Update Student">
</form>
</div>

<%
    } else {
        out.println("<p class='msg' style='color:red;'>Student not found!</p>");
    }
}
%>

<%
/* -------- UPDATE SECTION -------- */
if(request.getMethod().equals("POST") && request.getParameter("first_name") != null){

    PreparedStatement ps2 = con.prepareStatement(
        "UPDATE kiet_student SET " +
        "first_name=?, last_name=?, email=?, phone_no=?, password=?, address=? " +
        "WHERE library_id=?"
    );

    ps2.setString(1, request.getParameter("first_name"));
    ps2.setString(2, request.getParameter("last_name"));
    ps2.setString(3, request.getParameter("email"));
    ps2.setString(4, request.getParameter("phone_no"));
    ps2.setString(5, request.getParameter("password"));
    ps2.setString(6, request.getParameter("address"));
    ps2.setInt(7, Integer.parseInt(request.getParameter("library_id")));

    ps2.executeUpdate();

    out.println("<p class='msg' style='color:lightgreen;'>Student Updated Successfully</p>");
}
%>

</body>
</html>
