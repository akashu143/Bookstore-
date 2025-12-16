<%@ page import="java.sql.*" errorPage="error.jsp" contentType="text/html" pageEncoding="UTF-8" %>

<%--<%@page import="java.sql.*;" errorPage="error.jsp" contentType="text/html" pageEncoding="UTF-8"%>--%>
<%--<%@ page import="something.invalid, another.import" %>--%>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
    "http://www.w3.org/TR/html4/loose.dtd">

<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Login</title>
    </head>
    <body>
<%
    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_bookstore", "root", "akash");

        String uname = request.getParameter("uname");
        String password = request.getParameter("password");
        String usertype = request.getParameter("usertype");

        if(uname != null && !uname.trim().isEmpty() &&
           password != null && !password.trim().isEmpty() &&
           usertype != null && !usertype.equals("select")) {

            String query = "SELECT * FROM Admin_login WHERE username=? AND password=? AND usertype=?";
            ps = con.prepareStatement(query);
            ps.setString(1, uname);
            ps.setString(2, password);
            ps.setString(3, usertype);

            rs = ps.executeQuery();

            if(rs.next()) {
                String userdbName = rs.getString("username");
                String userdbPsw = rs.getString("password");
                String dbUsertype = rs.getString("usertype");

                if(uname.equals(userdbName) && password.equals(userdbPsw) && dbUsertype.equalsIgnoreCase("Administrator")) {
                    session.setAttribute("uname", userdbName);
                    session.setAttribute("usertype", dbUsertype);
                    response.sendRedirect("AdministratorHome.jsp");
                } else {
                    response.sendRedirect("error.jsp");
                }
            } else {
                response.sendRedirect("error.jsp");
            }
        }
    } catch(Exception e) {
        e.printStackTrace();
    } finally {
        try { if(rs != null) rs.close(); } catch(Exception e){}
        try { if(ps != null) ps.close(); } catch(Exception e){}
        try { if(con != null) con.close(); } catch(Exception e){}
    }
%>

    </body>
</html>