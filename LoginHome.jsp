<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Online Book Store</title>
        <style>
            body {
                margin: 0;
                padding: 0;
                font-family: Arial, sans-serif;
                background: linear-gradient(to right, #74ebd5, #acb6e5);
            }
           
            .container {
                max-width: 700px;
                margin: 50px auto;
                text-align: center;
                background-color: #fff;
                padding: 30px;
                border-radius: 12px;
                box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
            }
            h1 {
                font-size: 28px;
                color: #333;
                margin-bottom: 20px;
            }
            p {
                font-size: 18px;
                margin: 10px 0;
                color: #555;
            }
            a {
                text-decoration: none;
            }
            .btn {
                display: inline-block;
                width: 80%;
                padding: 12px 20px;
                margin-top: 12px;
                background: #4CAF50;
                color: white;
                font-size: 18px;
                border-radius: 8px;
                transition: all 0.3s ease-in-out;
                cursor: pointer;
            }
            .btn:hover {
                background: #45a049;
                transform: translateY(-3px);
                box-shadow: 0 6px 18px rgba(0, 0, 0, 0.2);
            }
            .btn-secondary {
                background: #2196F3;
            }
            .btn-secondary:hover {
                background: #1e87e5;
            }
            .btn-home {
                background: #FF5722;
            }
            .btn-home:hover {
                background: #e64a19;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <h1>Welcome to the E-Book Store</h1>
            <br>
            <p>Register yourself, browse books, and buy with huge discounts!</p>
            <br>

            <p><strong>Admin Login</strong></p>
            <a href="Login.jsp" class="btn">Click here for Admin Login</a>

            <p><strong>Customer Login (Already a registered user?)</strong></p>
            <a href="Login_1.jsp" class="btn btn-secondary">Click here for Customer Login</a>

            <p><strong>New User!</strong></p>
            <a href="register.jsp" class="btn">Click here for Registration</a>
            <br><br>
            
            <a href="index.jsp" class="btn btn-home">Go to Home Page</a>
        </div>
    </body>
</html>
