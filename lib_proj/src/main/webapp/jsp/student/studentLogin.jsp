<%@ include file="../db.jsp" %>

<!DOCTYPE html>
<html>
<head>
<title>Student Login</title>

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

    .login-box {
        background: #1f1f1f;
        padding: 30px;
        width: 340px;
        border-radius: 12px;
        box-shadow: 0 0 10px rgba(255,255,255,0.12);
    }

    h2 {
        text-align: center;
        margin-bottom: 20px;
    }

    input[type="number"],
    input[type="text"] {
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

<div class="login-box">
    <h2>Student Login</h2>

    <form method="post">
        Student ID:
        <input type="number" name="sid">

        Phone:
        <input type="text" name="phone">

        <input type="submit" value="Login">
    </form>

    <%
    if(request.getMethod().equals("POST")){
        int sid = Integer.parseInt(request.getParameter("sid"));
        String ph = request.getParameter("phone");

        PreparedStatement ps = con.prepareStatement(
           "SELECT * FROM kiet_student WHERE library_id=? AND phone_no=?"
        );
        ps.setInt(1, sid);
        ps.setString(2, ph);
        ResultSet rs = ps.executeQuery();

        if(rs.next()){
            session.setAttribute("student", sid);
            response.sendRedirect("studentHome.jsp");
        } else {
            out.println("<p class='msg'>Invalid Login</p>");
        }
    }
    %>
</div>

</body>
</html>
