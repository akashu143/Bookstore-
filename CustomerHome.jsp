<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">

<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" type="text/css" href="css/CustStyle.css"/>        
        <title>Welcome</title>
    </head>
    <body>
    <center>

      <jsp:include page="Header2.jsp"></jsp:include>
    <h2>Welcome, <%=session.getAttribute("uname")%></h2>
    <jsp:include page="UserLeftPanel.jsp"></jsp:include>

<div class="image">
    <a href="C-Programming.jsp"> <img src="img\engbook.jpg" alt="Logo" width="230" height="300"/> </a>
   
    <a href="C-Programming.jsp"> <img src="img\C-Programming.jpg" alt="Logo" width="230" height="300"/> </a>
    <img src="img\python.jpg" alt="Logo" width="230" height="300"/>
    <img src="img\datastubook.jpg" alt="Book" width="230" height="300"/>
     
    
</div>
    <div id="content" class="column-right">	
    </div>

<jsp:include page="Footer.jsp"></jsp:include>
</center>
</body>
</html>
