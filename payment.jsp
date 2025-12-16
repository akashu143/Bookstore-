<%@ page import="java.sql.*" %>
<%
Integer userId = (Integer) session.getAttribute("userId");
if(userId == null){
    response.sendRedirect("login.jsp?redirect=payment.jsp");
    return;
}

String orderId = request.getParameter("orderId");
String title = request.getParameter("title");
String price = request.getParameter("price");

if("POST".equalsIgnoreCase(request.getMethod())){
    // Payment success simulation
    response.sendRedirect("feedback.jsp?orderId="+orderId+"&title="+title);
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Payment</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">
<div class="container mt-5">
    <div class="card p-4 shadow">
        <h3>Payment</h3>
        <p><strong>Book:</strong> <%= title %></p>
        <p><strong>Amount:</strong> $<%= price %></p>
        <form method="post">
            <label class="form-label">Choose Payment Method</label>
            <select class="form-control mb-3" required>
                <option>UPI</option>
                <option>Credit Card</option>
                <option>Debit Card</option>
                <option>Cash on Delivery</option>
            </select>
            <button type="submit" class="btn btn-success w-100">Pay Now</button>
        </form>
    </div>
</div>
</body>
</html>
