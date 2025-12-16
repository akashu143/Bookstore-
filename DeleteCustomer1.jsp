<%@page import="java.sql.*" contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Processing.....</title>
    </head>
    <body>
        <%
        try
        { //begin of try block
                String emailid=request.getParameter("email");
                Connection con=null;
                PreparedStatement ps=null;
                Class.forName("com.mysql.jdbc.Driver");
                con=DriverManager.getConnection("jdbc:mysql://localhost:3306/E_bookstore","root","akash");

                ps=con.prepareStatement("delete from customer_reg1 where emailid=?");
                ps.setString(1,emailid);
                int flag=ps.executeUpdate();
                if(flag==1)
                {%>
                    <jsp:forward page="DeleteCustomerConfirm.jsp"></jsp:forward>
                <%}
                else
               {%>
                    <jsp:forward page="DeleteCustomerError.jsp"></jsp:forward>
                <%}
            }//end of try block
            catch(Exception e)
            {
                out.println(e);
            }
        %>
    </body>
</html>