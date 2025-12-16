<%@page import="java.sql.*" errorPage="error.jsp" contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">

<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">        
        <title>Data Processing...</title>
    </head>
    <body>
       <%
        try
        { //begin of try block
        Connection con=null;
        PreparedStatement ps=null;
        String track=request.getParameter("track");
        String courier=request.getParameter("courier");
        String ddate=request.getParameter("ddate");
        
        Class.forName("com.mysql.jdbc.Driver");        
        con=DriverManager.getConnection("jdbc:mysql://localhost:3306/E_bookstore","root","akash");
        ps=con.prepareStatement("insert into dispatch values(?,?,?)");
        ps.setString(1,track);
        ps.setString(2,courier);
        ps.setString(3,ddate);
    
       
        int flag=ps.executeUpdate();        
        if(flag==1)
            {%>
                <jsp:forward page="AddDispatchConfirm.jsp"></jsp:forward>
               <%}
        else
            {%>
                <jsp:forward page="error.jsp"></jsp:forward>
            <%}
        } //end of try block
        catch(Exception e)
        {
            System.out.println(e);
        }
   %>
    </body>
</html>