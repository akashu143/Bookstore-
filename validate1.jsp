
<%@ page import="java.sql.*" errorPage="error.jsp" contentType="text/html" pageEncoding="UTF-8" %>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">

<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Login Processing...</title>
    </head>
    <body>
       <%
        try
        { //begin of try block
        Connection con=null;
        PreparedStatement ps=null;        
        Class.forName("com.mysql.jdbc.Driver");
        con=DriverManager.getConnection("jdbc:mysql://localhost:3306/e_bookstore","root","akash");
        String query="select * from customer_reg1 where emailid=? and password=? and login_type=?";

        String uname=request.getParameter("email"); 
        String password=request.getParameter("password");
        String usertype=request.getParameter("usertype");

        if((!(uname.equals(null) || uname.equals("")) && !(password.equals(null) || password.equals(""))) && !usertype.equals("select"))
        {
            ps=con.prepareStatement(query);
            ps.setString(1, uname);
            ps.setString(2, password);
            ps.setString(3, usertype);

            ResultSet rs = ps.executeQuery();

            if(rs.next())
            {
                String emailid = rs.getString("emailid");
                String userdbPsw = rs.getString("password");
                String dbUsertype = rs.getString("login_type");
           
                if(uname.equals(emailid) && password.equals(userdbPsw) && usertype.equals("Customer"))
                {
                    session.setAttribute("uname",emailid);
                    session.setAttribute("usertype", dbUsertype);
                    response.sendRedirect("CustomerHome.jsp");

                }
                else
                {
                    response.sendRedirect("error.jsp");
                    rs.close();
                    ps.close();
                }
            }
            else
                {
                    response.sendRedirect("error.jsp");
                    rs.close();
                    ps.close();
                }
         }
       }
       catch(Exception e)
       {
           System.out.println(e);
       }
%>
    </body>
</html>