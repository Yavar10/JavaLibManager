<%@ page import="java.sql.*" %>
<%@ include file="../db.jsp" %>

<!DOCTYPE html>
<html>
<head>
<title>Add Book</title>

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
        width: 350px;
        border-radius: 12px;
        box-shadow: 0 0 12px rgba(255,255,255,0.12);
    }

    h2 {
        text-align: center;
        margin-bottom: 20px;
    }

    input[type="text"],
    input[type="number"] {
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
    <h2>Add Book</h2>

    <form method="post">
        Title:
        <input type="text" name="title">

        Author:
        <input type="text" name="author">

        Quantity:
        <input type="number" name="qty">

        <input type="submit" value="Add Book">
    </form>

    <%
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        try {
            String sql = "INSERT INTO books (book_id, title, author, quantity) VALUES (book_seq.NEXTVAL, ?, ?, ?)";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, request.getParameter("title"));
            ps.setString(2, request.getParameter("author"));
            ps.setInt(3, Integer.parseInt(request.getParameter("qty")));

            ps.executeUpdate();
            ps.close();

            out.println("<p class='msg' style='color:lightgreen;'>Book Added Successfully!</p>");
        }
        catch (Exception e) {
            out.println("<p class='msg' style='color:red;'>Error: " + e.getMessage() + "</p>");
        }
    }
    %>

</div>

</body>
</html>
