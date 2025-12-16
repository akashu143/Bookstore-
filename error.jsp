<%@page isErrorPage="true" contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">

<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="css/style.css" type="text/css">
        <title>Error Processing...</title>
    </head>
    <body>
        <jsp:include page="Header.jsp"></jsp:include>
        <h1>Username or password is incorrect! Try Again.</h1>
        <a href="index.jsp"><button name="Click to Login Again" value=""/>Click to Login Again</a>
    </body>
</html>
