<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Fiction Books - E-Book Store</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        body { background: #f9f9f9; }
        h1 { text-align: center; margin: 30px 0; font-weight: bold; }
        .book-gallery {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
            gap: 20px;
            padding: 20px;
        }
        .book-card {
            background: #fff;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            transition: 0.3s;
        }
        .book-card:hover { transform: scale(1.05); }
        .book-card img { width: 100%; height: 250px; object-fit: cover; }
        .book-card .info { padding: 10px; text-align: center; }
    </style>
</head>
<body>
<jsp:include page="HeaderIndex.jsp"></jsp:include>

<h1>📖 Fiction Books</h1>

<div class="book-gallery container">
    <div class="book-card">
        <img src="https://covers.openlibrary.org/b/id/7222246-L.jpg" alt="1984">
        <div class="info">
            <h6>1984</h6>
            <p>Dystopian Fiction</p>
        </div>
    </div>
    <div class="book-card">
        <img src="https://covers.openlibrary.org/b/id/7984916-L.jpg" alt="To Kill a Mockingbird">
        <div class="info">
            <h6>To Kill a Mockingbird</h6>
            <p>Drama / Classic</p>
        </div>
    </div>
    <div class="book-card">
        <img src="https://covers.openlibrary.org/b/id/8379831-L.jpg" alt="The Alchemist">
        <div class="info">
            <h6>The Alchemist</h6>
            <p>Philosophy / Fiction</p>
        </div>
    </div>
    <div class="book-card">
        <img src="https://covers.openlibrary.org/b/id/12056906-L.jpg" alt="Sherlock Holmes">
        <div class="info">
            <h6>Sherlock Holmes</h6>
            <p>Mystery / Detective</p>
        </div>
    </div>
    <div class="book-card">
        <img src="https://covers.openlibrary.org/b/id/13784472-L.jpg" alt="The Hobbit">
        <div class="info">
            <h6>The Hobbit</h6>
            <p>Fantasy / Adventure</p>
        </div>
    </div>
</div>

<jsp:include page="Footer.jsp"></jsp:include>
</body>
</html>
