<%@ page language="java" import="java.sql.*"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Strict//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
<title>Update Books</title>
<link rel="stylesheet" href="css/style.css" type="text/css"/>
</head>
<body>
    <%
        String isbn=request.getParameter("isbn");
        Connection con=null;
	PreparedStatement stmt=null;
    	ResultSet rs=null;
        try
        {
            Class.forName("com.mysql.jdbc.Driver");
            con=DriverManager.getConnection("jdbc:mysql://localhost:3306/E_bookstore","root","akash");
            stmt= con.prepareStatement("SELECT * from books where isbn_no=?");
            stmt.setString(1,isbn);
            rs = stmt.executeQuery();
            if(rs.next())
            {
            %>
 <form method="get" action="UpdateBooks2.jsp?param=<%=isbn%>">

<jsp:include page="Header.jsp"></jsp:include>
    <center>
    <h2>Only Change in Quantity, Book Edition, Price and Discount is Permitted</h2>

<table border="1" cellpadding="10" cellspacing="0" style="border-collapse: collapse">
<tr>
    <td>ISBN Number:</td>
    <td><input type="text" disabled value="<%=rs.getString(1)%>" name="isbn" size="25" tabindex="1"/></td>
</tr>
<tr>
    <td>Book Category:</td>
    <td><input type="text" disabled value="<%=rs.getString(2)%>" name="bookcat"size="25" tabindex="2"/></td>
</tr>
<tr>
    <td>Book Title:</td>
    <td><input type="text" disabled value="<%=rs.getString(3)%>" name="btitle"size="25" tabindex="3"/></td>
</tr>
<tr>
	<td>Author Name:</td>
	<td><input type="text" disabled value="<%=rs.getString(4)%>" name="author"size="25" tabindex="4"/></td>
</tr>
<tr>
        <td>Publisher Name:</td>
	<td><input type="text" disabled value="<%=rs.getString(5)%>" name="pubname"size="25"  tabindex="5"/></td>
</tr>
<tr>
        <td>Quantity:</td>
	<td><input type="text" value="<%=rs.getString(6)%>" name="qty" size="25"  tabindex="6"/></td>
</tr>
<tr>
        <td>First Publication:</td>
	<td><input type="text" disabled value="<%=rs.getString(7)%>" name="firstpub"size="25"  tabindex="7"/></td>
</tr>
<tr>
    <td>Edition:</td>      
    <td>
    <select name="Edition" id="edition"value="<%=rs.getString(8)%>" name="edition" tabindex="8" required>
                    <option value="1st">1st</option>
                    <option value="2nd">2nd</option>
                    <option value="3rd">3rd</option>
                    <option value="4th">4th</option>
                    <option value="5th">5th</option>
                    <option value="6th">6th</option>
                    <option value="7th">7th</option>
                    <option value="8th">8th</option>
                    <option value="9th">9th</option>
                    <option value="10th">10th</option>
                </select>
                </td>
            </tr>
<tr>
    <td>Price(in INR):</td>
    <td><input type="text" value="<%=rs.getString(9)%>" name="price"size="25"  tabindex="9"/></td>
</tr>
<tr>
    <td>Discount %:</td>
    <td><input type="text" value="<%=rs.getString(10)%>" name="discount"size="25"  tabindex="10"/></td>
</tr>
    <tr>
        <td></td>
    <td><input type="submit" value="Update Book"></input>
        <input type="reset" value="Reset"></input></td>
    </tr>
</table>
    </center>
<jsp:include page="Footer.jsp"></jsp:include>

<%
}
           else
            {
                out.println("<h1>Oops! Invalid ISBN Number. Check your ISBN Number and try again.</h1>");
            }
        } //end of try block
            catch(Exception e)
            {System.out.println(e);}
%>
</form>
</body>
</html>
