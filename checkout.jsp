<%@ page import="java.sql.*" %>
<%
    // User login check
    Integer userId = (Integer) session.getAttribute("userId");
    if(userId == null){
        response.sendRedirect("login.jsp?redirect=checkout.jsp?title="+request.getParameter("title")+"&price="+request.getParameter("price"));
        return;
    }

    String title = request.getParameter("title");
    String price = request.getParameter("price");
    int orderId = 0;

    if("POST".equalsIgnoreCase(request.getMethod())){
        try{
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_bookstore","root","akash");
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO orders(user_id,book_title,price) VALUES(?,?,?)",
                Statement.RETURN_GENERATED_KEYS
            );
            ps.setInt(1,userId);
            ps.setString(2,title);
            ps.setString(3,price);
            ps.executeUpdate();

            // Get generated orderId
            ResultSet rs = ps.getGeneratedKeys();
            if(rs.next()){
                orderId = rs.getInt(1);
            }
            con.close();

            // Redirect to payment page
            response.sendRedirect("payment.jsp?orderId="+orderId+"&title="+title+"&price="+price);
            return;
        }catch(Exception e){ out.println("Error: "+e); }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Checkout</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">
<div class="container mt-5">
    <div class="card p-4 shadow">
        <h3 class="mb-3">Checkout</h3>
        <p><strong>Book:</strong> <%= title %></p>
        <p><strong>Price:</strong> $<%= price %></p>
        <form method="post">
            <button type="submit" class="btn btn-primary w-100">Confirm Order</button>
        </form>
    </div>
</div>
</body>
</html>
