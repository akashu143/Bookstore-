<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">

<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width,initial-scale=1">
        <link rel="stylesheet" href="css/partition.css" type="text/css"/>
        <title>C-Programming</title>
    </head>
    <body>
          <jsp:include page="Header.jsp"></jsp:include>
        <h2 align="center">Welcome, <%=session.getAttribute("uname")%></h2>
        <div class="row">
            <div class="column" style="background-color: #ffffff;">
            <img src="img\C-Programming.jpg" alt="Book" width="300" height="400"/><br><br>
            <a href="cart.jsp"><input type="button" value="Add to Cart"></a>
            </div>
            <div class="column" style="background-color: #ffffff;">
            <p align="justify">C Programming - by Shimpy Goyal, Charul Dewan, Meenakshi Yadav, Preety | Delhi Publishing House | 2 <sup>nd</sup> Edition</p>
            <p><b><u>Special Price</u></b></p>
            <h2>Rs. 459 <strike>Rs. 559</strike></h2><br>
            <h2>Author:Shimpy Goyal</h2><br>
            <h3>Net Quantity:1</h3>
            </div>
         </div>
    </body>
</html>
