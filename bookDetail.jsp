<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.net.URLDecoder" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Book Details</title>

    <!-- Bootstrap 5 -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

    <style>
        body {
            font-family: 'Roboto', sans-serif;
            background: linear-gradient(135deg,#f8fbff,#eaf7f6);
            margin: 0;
            padding: 0;
        }
        .book-detail {
            max-width: 1000px;
            margin: 40px auto;
            background: #fff;
            border-radius: 16px;
            overflow: hidden;
            box-shadow: 0 12px 28px rgba(0,0,0,0.1);
            display: flex;
            flex-wrap: wrap;
        }
        .book-detail img {
            flex: 1;
            width: 100%;
            max-width: 400px;
            height: auto;
            object-fit: cover;
        }
        .book-info {
            flex: 2;
            padding: 30px;
        }
        .book-info h2 {
            font-size: 28px;
            font-weight: bold;
            margin-bottom: 10px;
            color: #1a202c;
        }
        .book-info h5 {
            font-size: 18px;
            margin-bottom: 20px;
            color: #4a5568;
        }
        .book-info p {
            font-size: 16px;
            margin-bottom: 20px;
            line-height: 1.6;
            color: #2d3748;
        }
        .price {
            font-size: 22px;
            font-weight: bold;
            color: #0072ff;
            margin-bottom: 20px;
        }
        .btn-buy {
            background: linear-gradient(90deg,#00c6ff,#0072ff);
            color: #fff;
            padding: 12px 24px;
            font-size: 16px;
            border: none;
            border-radius: 30px;
            transition: transform 0.3s, box-shadow 0.3s;
        }
        .btn-buy:hover {
            transform: scale(1.05);
            box-shadow: 0 8px 20px rgba(0,114,255,0.4);
        }
    </style>
</head>
<body>

<jsp:include page="HeaderIndex.jsp"></jsp:include>

<%
    String title = request.getParameter("title");
    String author = request.getParameter("author");
    String cat = request.getParameter("cat");
    String price = request.getParameter("price");

    if(title != null) title = URLDecoder.decode(title, "UTF-8");
    if(author != null) author = URLDecoder.decode(author, "UTF-8");
    if(cat != null) cat = URLDecoder.decode(cat, "UTF-8");
    if(price != null) price = URLDecoder.decode(price, "UTF-8");
%>

<div class="book-detail container">
    <!-- Book Image (temporary placeholder, real project me DB se fetch karna hoga) -->
    <img src="https://covers.openlibrary.org/b/title/<%= title != null ? title.replace(" ","%20") : "default" %>-L.jpg" alt="<%= title %>">

    <div class="book-info">
        <h2><%= title %></h2>
        <h5>By <%= author %></h5>
        <p><strong>Category:</strong> <%= cat %></p>
        <p>
            This is a detailed description of the book <%= title %>.  
            It provides insights into the story, main ideas, and why this book is popular in the <%= cat %> category.
            (Later you can connect this dynamically with database).
        </p>
        <div class="price">$<%= price %></div>
        <button class="btn-buy">🛒 Buy Now</button>
    </div>
</div>

<jsp:include page="Footer.jsp"></jsp:include>

</body>
</html>
