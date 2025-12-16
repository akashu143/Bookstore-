<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">

<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Delete Customer</title>
        <link rel="stylesheet" href="css/style.css" type="text/css">
    </head>
     <form name="myform" method="post" action="DeleteCustomer1.jsp">
    <body>
         <jsp:include page="Header.jsp"></jsp:include>
         <fieldset>
        <legend>Delete Customer</legend>
        <table>
           <tr>
                <th>Enter Email ID:</th>
                <td><input type="text" name="email" required></td>
            </tr>           
         <tr>
                <td><input type="submit" value="Delete"></td>
            </tr>
         </table>
        </fieldset>
        <jsp:include page="Footer.jsp"></jsp:include>
    </body>
    </form>
</html>
