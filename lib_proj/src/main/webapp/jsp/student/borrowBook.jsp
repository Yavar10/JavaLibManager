<%@ include file="../db.jsp" %>
<!DOCTYPE html>
<html>
<head>
<style>
    body {
        font-family: Arial, sans-serif;
        background: #111;
        margin: 0;
        padding: 0;

        display: flex;
        justify-content: center;
        align-items: center;

        height: 100vh;
        color: white;
    }

    .borrow-box {
        background: #1f1f1f;
        padding: 30px;
        width: 350px;
        border-radius: 12px;
        box-shadow: 0 0 12px rgba(255,255,255,0.1);
    }

    h2 {
        text-align: center;
        margin-bottom: 20px;
        font-weight: 600;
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

<div class="borrow-box">
    <h2>Borrow Book</h2>

    <form method="post">
        Book ID to Borrow:
        <input type="number" name="bid">
        <input type="submit" value="Borrow Book">
    </form>

    <%
    if(request.getMethod().equals("POST")){
        int bid = Integer.parseInt(request.getParameter("bid"));
        int sid = (Integer) session.getAttribute("student");

        PreparedStatement ps1 = con.prepareStatement(
            "UPDATE books SET quantity = quantity - 1 WHERE book_id=? AND quantity > 0"
        );
        ps1.setInt(1, bid);
        int updated = ps1.executeUpdate();

        if(updated ==1){
            PreparedStatement ps2 = con.prepareStatement(
               "INSERT INTO issue_log VALUES(issue_seq.nextval,?, ?, SYSDATE, NULL)"
            );
            ps2.setInt(1, bid);
            ps2.setInt(2, sid);
            ps2.executeUpdate();

            out.println("<p class='msg'>Book Borrowed Successfully</p>");
        } else {
            out.println("<p class='msg'>Book Not Available</p>");
        }
    }
    %>
</div>

</body>
</html>
