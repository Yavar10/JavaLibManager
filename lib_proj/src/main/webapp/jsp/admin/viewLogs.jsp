<%@ include file="../db.jsp" %>

<%
if(session.getAttribute("admin") == null){
    response.sendRedirect("adminLogin.jsp");
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Borrow / Return Log</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background: #111;
        color: white;
        margin: 0;
        padding: 20px;
    }

    h2 {
        text-align: center;
        margin-bottom: 30px;
        font-size: 28px;
    }

    .table-container {
        display: flex;
        justify-content: center;
        width: 100%;
    }

    table {
        width: 90%;
        border-collapse: collapse;
        background: #1f1f1f;
        box-shadow: 0 0 12px rgba(255,255,255,0.1);
        border-radius: 10px;
        overflow: hidden;
    }

    th, td {
        padding: 12px;
        text-align: center;
    }

    th {
        background: #4a90e2;
        color: white;
        font-size: 18px;
    }

    tr:nth-child(even) {
        background: #2a2a2a;
    }

    tr:nth-child(odd) {
        background: #242424;
    }

    tr:hover {
        background: #333;
    }
</style>

</head>
<body>

<h2>Borrow / Return Log</h2>

<div class="table-container">
<table>
<tr>
    <th>Issue ID</th>
    <th>Book ID</th>
    <th>Student ID</th>
    <th>Issued On</th>
    <th>Returned On</th>
</tr>

<%
Statement st = con.createStatement();
ResultSet rs = st.executeQuery(
    "SELECT issue_id, book_id, student_id, issued_on, returned_on FROM issue_log ORDER BY issue_id DESC"
);

while(rs.next()){
%>
<tr>
    <td><%= rs.getInt(1) %></td>
    <td><%= rs.getInt(2) %></td>
    <td><%= rs.getInt(3) %></td>
    <td><%= rs.getDate(4) %></td>
    <td><%= rs.getDate(5) != null ? rs.getDate(5).toString() : "Not Returned" %></td>
</tr>
<%
}
%>

</table>
</div>

</body>
</html>
