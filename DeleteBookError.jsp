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
         <h1>Cannot delete book at this time! Check ISBN number and try again!</h1>
        <a href="DeleteBooks.jsp">Wanna Delete Books Click here</a>
          <jsp:include page="Footer.jsp"></jsp:include>
    </body>
</html>
