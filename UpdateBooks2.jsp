<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">

<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Processing...</title>
    </head>
<body>
    <%@page import="java.sql.*"%>
    <%@page import="java.io.*"%>
    <%
        String isbn=request.getParameter("isbn");
        String bookcat=request.getParameter("bookcat");
        String btitle=request.getParameter("btitle");
        String author=request.getParameter("author");
        String pubname=request.getParameter("pubname");
        String qty=request.getParameter("qty");
        String firstpub=request.getParameter("firstpub");
        String edition=request.getParameter("edition");
        String price=request.getParameter("price");
        String discount=request.getParameter("discount");

        try{   //begin of try block
                Connection con=null;
                PreparedStatement ps=null;
               Class.forName("com.mysql.jdbc.Driver");
               con=DriverManager.getConnection("jdbc:mysql://localhost:3306/E_bookstore","root","root");
               ps=con.prepareStatement("update books set bookcat=?, btitle=?, author=?, publisher=?, qty=?, firstpub=?, edition=?, price=?, discount_percent=? where isbn_no=?");
               
                ps.setString(1,bookcat);
                ps.setString(2,btitle);
                ps.setString(3,author);
                ps.setString(4,pubname);
                ps.setString(5,qty);
                ps.setString(6,firstpub);
                ps.setString(7,edition);
                ps.setString(8,price);
                ps.setString(9,discount);
                ps.setString(10,isbn);

          
                int flag=ps.executeUpdate();
               out.println("success");
                if(flag==0)
                {%>
                    <jsp:forward page="BooksUpdateConfirm.jsp"></jsp:forward>
                <%}
                else
                {
                    out.println("sql error");
                }
            } //end of try block
            catch(Exception e)
            {
                out.println(e);
            }
%>
    </body>
</html>


