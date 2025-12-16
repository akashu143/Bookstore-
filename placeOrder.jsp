<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    Integer userId = (Integer) session.getAttribute("userId");
    String bookId = request.getParameter("bookId");

    if(userId == null) {
        response.sendRedirect("login.jsp?msg=Please login first");
    } else {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/ebookstore","root","your_password");
            PreparedStatement ps = con.prepareStatement("INSERT INTO orders(user_id, book_id) VALUES(?, ?)");
            ps.setInt(1, userId);
            ps.setInt(2, Integer.parseInt(bookId));
            ps.executeUpdate();
            con.close();
            response.sendRedirect("orders.jsp?msg=Order placed successfully");
        } catch(Exception e){ out.println(e); }
    }
%>
