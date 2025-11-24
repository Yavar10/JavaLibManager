<%@ page import="java.sql.*" %>
<%
Connection con = null;
try {
    Class.forName("oracle.jdbc.driver.OracleDriver");
    con = DriverManager.getConnection(
            "jdbc:oracle:thin:@127.0.0.1:1521:XE",
            "parth",
            "Parth@123"
        );
} catch(Exception e){
    out.println("DB ERROR: "+ e);
}
%>
