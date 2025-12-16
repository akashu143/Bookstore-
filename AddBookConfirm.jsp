<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Book Added Successfully</title>
    
    <!-- External CSS -->
    <link rel="stylesheet" type="text/css" href="css/class.css"/>
    <link rel="stylesheet" type="text/css" href="css/CustStyle.css"/>
    <link rel="stylesheet" type="text/css" href="css/style.css"/>
    
    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(to right, #f1f4f9, #dff1ff);
            margin: 0;
            padding: 0;
            text-align: center;
        }

        .container {
            margin: 100px auto;
            padding: 40px;
            max-width: 600px;
            background-color: #ffffff;
            border-radius: 15px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
        }

        h1 {
            color: #2e7d32;
            margin-bottom: 30px;
        }

        .btn {
            display: inline-block;
            margin: 10px;
            padding: 12px 25px;
            font-size: 16px;
            text-decoration: none;
            color: #ffffff;
            background-color: #1976d2;
            border-radius: 8px;
            transition: background-color 0.3s ease;
        }

        .btn:hover {
            color:black;
            background-color: orange;
        }
    </style>
</head>

<body>
   

    <div class="container">
        <h1>📚 Book has been added successfully!</h1>
        <a href="AddBooks.jsp" class="btn">➕ Add More Books</a>
        <a href="AdministratorHome.jsp" class="btn">🏠 Back to Book Store</a>
    </div>

    <jsp:include page="Footer.jsp" />
</body>
</html>
