<%@ include file="../db.jsp" %>

<%
if(session.getAttribute("admin") == null){
    response.sendRedirect("adminLogin.jsp");
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Remove Book</title>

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

    .box {
        background: #1f1f1f;
        padding: 30px;
        width: 350px;
        border-radius: 12px;
        box-shadow: 0 0 10px rgba(255,255,255,0.12);
    }

    h2 {
        text-align: center;
        margin-bottom: 20px;
        font-size: 26px;
    }

    input[type="number"] {
        width: 100%;
        padding: 10px;
        margin: 8px 0 20px 0;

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

        background: #e24a4a;
        color: white;
        font-size: 16px;
        cursor: pointer;

        transition: 0.2s;
    }

    input[type="submit"]:hover {
        background: #c43a3a;
    }

    .msg {
        margin-top: 15px;
        text-align: center;
        font-size: 16px;
    }
</style>

</head>

<body>

<div class="box">
    <h2>Remove Book</h2>

    <form method="post">
        Book ID:
        <input type="number" name="bid">
        <input type="submit" value="Remove Book">
    </form>

    <%
    if(request.getMethod().equals("POST")){
        int bid = Integer.parseInt(request.getParameter("bid"));

        PreparedStatement ps = con.prepareStatement(
            "DELETE FROM books WHERE book_id=?"
        );
        ps.setInt(1, bid);
        int deleted = ps.executeUpdate();

        if(deleted == 1){
            out.println("<p class='msg' style='color:lightgreen;'>Book Removed</p>");
        } else {
            out.println("<p class='msg' style='color:red;'>Book Not Found</p>");
        }
    }
    %>
</div>

</body>
</html>
