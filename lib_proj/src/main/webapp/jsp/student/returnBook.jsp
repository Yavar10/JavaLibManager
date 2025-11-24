<%@ include file="../db.jsp" %>
<%
int sid = (Integer) session.getAttribute("student");
%>

<!DOCTYPE html>
<html>
<head>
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

    .return-box {
        background: #1f1f1f;
        padding: 30px;
        width: 350px;
        border-radius: 12px;
        box-shadow: 0 0 12px rgba(255,255,255,0.15);
    }

    h2 {
        text-align: center;
        margin-bottom: 20px;
    }

    input[type="number"] {
        width: 100%;
        padding: 10px;
        margin-top: 6px;
        margin-bottom: 15px;
        border-radius: 8px;
        border: none;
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
        font-size: 16px;
    }
</style>
</head>

<body>

<div class="return-box">
    <h2>Return Book</h2>

    <form method="post">
        Issue ID:
        <input type="number" name="iid">
        <input type="submit" value="Return Book">
    </form>

    <%
    if(request.getMethod().equals("POST")){
        int iid = Integer.parseInt(request.getParameter("iid"));

        PreparedStatement ps1 = con.prepareStatement(
          "SELECT book_id FROM issue_log WHERE issue_id=? AND student_id=? AND returned_on IS NULL"
        );
        ps1.setInt(1, iid);
        ps1.setInt(2, sid);
        ResultSet rs = ps1.executeQuery();

        if(rs.next()){
            int bookid = rs.getInt(1);

            PreparedStatement ps2 = con.prepareStatement(
                "UPDATE issue_log SET returned_on=SYSDATE WHERE issue_id=?"
            );
            ps2.setInt(1, iid);
            ps2.executeUpdate();

            PreparedStatement ps3 = con.prepareStatement(
                "UPDATE books SET quantity = quantity + 1 WHERE book_id=?"
            );
            ps3.setInt(1, bookid);
            ps3.executeUpdate();

            out.println("<p class='msg'>✔ Book Returned</p>");
        }
        else {
            out.println("<p class='msg'>❌ Invalid issue ID</p>");
        }
    }
    %>
</div>

</body>
</html>
