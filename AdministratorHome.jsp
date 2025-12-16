<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Welcome to E_Book Store</title>

    <!-- External CSS -->
    <link rel="stylesheet" type="text/css" href="css/class.css"/>
    <link rel="stylesheet" type="text/css" href="css/CustStyle.css"/>
    <link rel="stylesheet" type="text/css" href="css/style.css"/>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

    <style>
        body {
            font-family: 'Poppins', sans-serif;
            margin: 0;
            padding: 0;
            background: linear-gradient(to right, #e3f2fd, #f1f8ff);
        }

        header {
            text-align: center;
            padding: 30px;
            background-color: #1976d2;
            color: white;
        }

        header h1 {
            margin: 0;
            font-size: 28px;
        }

        header h2 {
            margin-top: 10px;
            font-size: 20px;
            font-weight: normal;
        }

        .container {
            display: flex;
            max-width: 1200px;
            margin: 40px auto;
            gap: 30px;
        }

        .sidebar {
            flex: 1;
            background-color: #ffffff;
            border-radius: 10px;
            padding: 20px;
            box-shadow: 0 10px 20px rgba(0,0,0,0.1);
        }

        .sidebar h4 {
            margin-bottom: 15px;
            color: #333;
            border-bottom: 2px solid #1976d2;
            padding-bottom: 5px;
        }

        .sidebar ul {
            list-style: none;
            padding: 0;
        }

        .sidebar ul li {
            margin: 10px 0;
        }

        .sidebar ul li a {
            text-decoration: none;
            color: #1976d2;
            font-weight: 500;
            transition: all 0.3s;
        }

        .sidebar ul li a:hover {
            color: #0d47a1;
            text-decoration: underline;
        }

        

        footer {
            text-align: center;
            margin-top: 50px;
        }
    </style>
</head>

<body>
    <header>
        <h1>📚 Welcome to E-Book Store Management Portal</h1>
        <h2>Welcome, <%= session.getAttribute("uname") %></h2>
    </header>

    <div class="container">
        <div class="sidebar">
            <h4>🛠️ Operations</h4>
            <ul>
                <li><a href="AddBooks.jsp" target="_blank">➕ Add Books</a></li>
                <li><a href="DeleteBooks.jsp" target="_blank">🗑️ Delete Books</a></li>
                <li><a href="UpdateBooks.jsp" target="_blank">✏️ Update Books</a></li>
                <li><a href="dispatch.jsp" target="_blank">🚚 Add Dispatch Details</a></li>
                <li><a href="DeleteCustomer.jsp" target="_blank">🧹 Delete Customer</a></li>
                <li><a href="logout.jsp">🚪 Logout</a></li>
            </ul>
        </div>

        <div class="sidebar">
            <h4>📊 Reports</h4>
            <ul>
                <li><a href="ViewBooks.jsp" target="_blank">📚 View Books</a></li>
                <li><a href="./BooksInventory" target="_blank">📦 Books Inventory</a></li>
                <li><a href="CustomerList.jsp" target="_blank">👥 Customer List</a></li>
                <li><a href="SellingList.jsp" target="_blank">🧾 View Order</a></li>
                <li><a href="total_sa.jsp" target="_blank">💰 Total Sales</a></li>
                <li><a href="./Dispatch_Tracking" target="_blank">🚚 Dispatch Details</a></li>
            </ul>
        </div>
    </div>

  

    <footer>
        <jsp:include page="Footer.jsp"/>
    </footer>
</body>
</html>
