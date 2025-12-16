<%@ page import="java.util.Date" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">

<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Add Book Dispatch Information</title>
          <link rel="stylesheet" href="css/style.css" type="text/css">
    </head>
   <form name="myform" method="post" action="dispatch1.jsp">
    <body>
         <jsp:include page="Header.jsp"></jsp:include>
         <fieldset>
        <legend>Add Book Dispatch Details</legend>
        <table>
            
             <tr>
                <th>Courier Name:</th>
                <td>
                <select name="courier" required>
                    <option value="akashganga">Akash Ganga</option>
                    <option value="firstflight">First Flight</option>
                    <option value="dtdc">DTDC</option>
                    <option value="bluedart">Blue Dart</option>
                </select>
                </td>
            </tr>
            <tr>
                <th>Dispatch Date:</th>

<%
  Date date = new Date();
%>


                <td><input type="date" name="ddate" value="<%= date %>"required></td>
            </tr>            
            <tr>
                <td><input type="submit" value="Add Dispatch Detail"></td>
                <td><input type="reset" value="Reset"></td>
            </tr>
         </table>
        </fieldset>
        <jsp:include page="Footer.jsp"></jsp:include>
    </body>
    </form>
</html>