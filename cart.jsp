<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">

<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Add Books to Portal</title>
          <link rel="stylesheet" href="css/style.css" type="text/css">
    </head>
   <form name="myform" method="post" action="order.jsp">
    <body>
         <jsp:include page="Header.jsp"></jsp:include>
         <fieldset>
        <legend>Add Book Information</legend>
        <table>            
            <tr>
                <th>Book Title:</th>
                <td><label>C Programming</label></td>
            </tr>                        
            <tr>
                <th>Quantity</th>
                <td><select name="qty" required>
                    <option value="1">1</option>
                    <option value="2">2</option>
                    <option value="3">3</option>
                    <option value="4">4</option>
                    <option value="5">5</option>
                    <option value="6">6</option>
                    <option value="7">7</option>
                    <option value="8">8</option>
                    <option value="9">9</option>
                    <option value="10">10</option>
                </select></td>
            </tr>            
            
            <tr>
                <th>Price (in INR):</th>
                <td><input type="text" name="price" required></td>

            </tr>
             <tr>
                <th>Discount (%):</th>
                <td><input type="text" name="discount" required></td>
            </tr>
            <tr>
                <td><input type="submit" value="Place Order"></td>
                <td><input type="reset" value="Cancel Order"></td>
            </tr>
         </table>
        </fieldset>
        <jsp:include page="Footer.jsp"></jsp:include>
    </body>
    </form>
</html>