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
        String isbn=request.getParameter("isbn");
        String cat=request.getParameter("Category");
        String btitle=request.getParameter("btitle");
        String author=request.getParameter("author");
        String pub=request.getParameter("Publisher");
        String qty=request.getParameter("qty");
        String fpub=request.getParameter("FirstPublished");
        String edition=request.getParameter("Edition");
        String price=request.getParameter("price");
        String discount=request.getParameter("discount");
        Class.forName("com.mysql.jdbc.Driver");        
        con=DriverManager.getConnection("jdbc:mysql://localhost:3306/e_bookstore","root","akash");
        ps=con.prepareStatement("insert into books values(?,?,?,?,?,?,?,?,?,?)");
        ps.setString(1,isbn);
        ps.setString(2,cat);
        ps.setString(3,btitle);
        ps.setString(4,author);
        ps.setString(5,pub);
        ps.setString(6,qty);
        ps.setString(7,fpub);
        ps.setString(8,edition);
        ps.setString(9,price);
        ps.setString(10,discount);
       
        int flag=ps.executeUpdate();        
        if(flag==1)
            {%>
                <jsp:forward page="AddBookConfirm.jsp"></jsp:forward>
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