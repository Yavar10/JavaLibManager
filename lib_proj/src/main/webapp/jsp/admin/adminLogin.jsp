<%@ include file="../db.jsp" %>

<!DOCTYPE html>
<html>
<head>
<style>
    body {
        margin: 0;
        padding: 0;
        font-family: Arial, sans-serif;
        background: #111;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        color: white;
    }

    .login-box {
        background: #1f1f1f;
        padding: 30px;
        border-radius: 12px;
        width: 320px;
        box-shadow: 0 0 15px rgba(255,255,255,0.1);
    }

    .login-box h2 {
        text-align: center;
        margin-bottom: 20px;
        font-weight: 600;
        color: #fff;
    }

    .login-box label {
        font-size: 14px;
    }

    .login-box input[type="text"],
    .login-box input[type="password"] {
        width: 100%;
        padding: 10px;
        margin-top: 6px;
        margin-bottom: 18px;
        border-radius: 8px;
        border: none;
        outline: none;
        background: #2d2d2d;
        color: white;
    }

    .login-box input[type="submit"] {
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

    .login-box input[type="submit"]:hover {
        background: #3a78c2;
    }

    .error {
        margin-top: 15px;
        color: #ff4f4f;
        text-align: center;
        font-size: 14px;
    }
</style>
</head>

<body>

<div class="login-box">
    <h2>Admin Login</h2>

    <form method="post">
        <label>Admin ID:</label>
        <input type="text" name="aid">

        <label>Password:</label>
        <input type="password" name="pass">

        <input type="submit" value="Login">
    </form>

    <%
        if(request.getMethod().equals("POST")){
            String id = request.getParameter("aid");
            String pw = request.getParameter("pass");

            PreparedStatement ps = con.prepareStatement(
            "SELECT * FROM admin WHERE admin_id=? AND password=?"
            );
            ps.setString(1, id);
            ps.setString(2, pw);
            ResultSet rs = ps.executeQuery();

            if(rs.next()){
                session.setAttribute("admin", id);
                response.sendRedirect("adminHome.jsp");
            } else {
                out.println("<div class='error'>Invalid Admin Login</div>");
            }
        }
    %>
</div>

</body>
</html>
