<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">

<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
          <link rel="stylesheet" type="text/css" href="css/class.css"/>
        <link rel="stylesheet" type="text/css" href="css/CustStyle.css"/>
        <link rel="stylesheet" type="text/css" href="css/style.css"/>
        <title>P Page</title>
    </head>
    <body>
        <jsp:include page="Header.jsp"></jsp:include>
         <h1>Incorrect ISBN Number. Enter Valid ISBN Number</h1>
        <a href="UpdateBooks.jsp">Click Here to Try Again!</a>
          <jsp:include page="Footer.jsp"></jsp:include>
    </body>
</html>
