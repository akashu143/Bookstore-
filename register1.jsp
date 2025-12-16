<%@ page import="java.sql.*" errorPage="error.jsp" contentType="text/html" pageEncoding="UTF-8" %>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">

<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <link rel="stylesheet" href="css/style.css" type="text/css"/>
    <title>Data Processing...</title>
</head>
<body>
<%
try {
    Connection con = null;
    PreparedStatement ps = null;
    String email = request.getParameter("email");
    String password = request.getParameter("password");
    String loginas = request.getParameter("Login_As");
    String fname = request.getParameter("firstname");
    String lname = request.getParameter("lastname");
    String gender = request.getParameter("gender");
    String contact = request.getParameter("contact");
    String address = request.getParameter("address");

    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_bookstore?serverTimezone=UTC", "root", "akash");
    ps = con.prepareStatement("insert into customer_reg1 values(?,?,?,?,?,?,?,?)");
    ps.setString(1, email);
    ps.setString(2, password);
    ps.setString(3, loginas);
    ps.setString(4, fname);
    ps.setString(5, lname);
    ps.setString(6, gender);
    ps.setString(7, contact);
    ps.setString(8, address);

    int flag = ps.executeUpdate();
    if (flag == 1) {
%>
        <jsp:include page="Header.jsp"></jsp:include>
        <h1 align="center">Registration Successful!</h1>
        <meta http-equiv="Refresh" content="2;url=Login_1.jsp" />
<%
    }
} catch (Exception e) {
    out.print(e.getMessage());
}
%>
</body>
</html>
