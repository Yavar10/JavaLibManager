<%
if(session.getAttribute("student") == null){
    response.sendRedirect("studentLogin.jsp");
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Student Dashboard</title>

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
        height: 100vh;
    }

    h2 {
        margin-top: 40px;
        margin-bottom: 30px;
        font-size: 26px;
        text-align: center;
    }

    ul {
        list-style: none;
        padding: 0;
        margin: 0;
        width: 300px;
    }

    ul li {
        margin: 15px 0;
        text-align: center;
    }

    ul li a {
        display: block;
        background: #1f1f1f;
        padding: 15px;
        border-radius: 10px;
        text-decoration: none;
        color: white;
        font-size: 18px;
        transition: 0.2s;
        box-shadow: 0 0 10px rgba(255,255,255,0.08);
    }

    ul li a:hover {
        background: #4a90e2;
    }
</style>

</head>

<body>

<h2>Welcome Student ID: <%= session.getAttribute("student") %></h2>

<ul>
    <li><a href="borrowBook.jsp">Borrow Book</a></li>
    <li><a href="returnBook.jsp">Return Book</a></li>
    <li><a href="viewMyBooks.jsp">View My Borrowed Books</a></li>
    <li><a href="studentLogout.jsp">Logout</a></li>
</ul>

</body>
</html>
