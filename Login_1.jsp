<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">

<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Customer already registered  Login</title>
        <link rel="stylesheet" href="css/style.css" type="text/css">
        <style>
             body {
                margin: 0;
                padding: 0;
                font-family: Arial, sans-serif;
                background: linear-gradient(to right, #74ebd5, #acb6e5);
            }
            .login-container {
                width: 100%;
                max-width: 400px;
                margin: 80px auto;
                padding: 25px;
                background-color: #fff;
                border-radius: 12px;
                box-shadow: 0 12px 24px rgba(0, 0, 0, 0.1);
                text-align: center;
            }
            
            h2 {
                font-size: 24px;
                color: #333;
                margin-bottom: 20px;
            }

            table {
                width: 100%;
                border-collapse: collapse;
            }

            th {
                text-align: left;
                padding: 10px;
                font-size: 16px;
                color: #333;
            }

            td {
                padding: 10px;
            }

            input[type="text"], input[type="password"], select {
                width: 100%;
                padding: 12px;
                border: 1px solid #ccc;
                border-radius: 8px;
                font-size: 16px;
                transition: border 0.3s ease-in-out;
            }

            input[type="text"]:focus, input[type="password"]:focus, select:focus {
                border-color: #4CAF50;
                outline: none;
            }

            input[type="submit"] {
                width: 100%;
                padding: 12px;
                background-color: #4CAF50;
                color: white;
                font-size: 18px;
                border: none;
                border-radius: 8px;
                cursor: pointer;
                transition: background-color 0.3s ease-in-out;
            }

            input[type="submit"]:hover {
                background-color: #45a049;
                box-shadow: 0 6px 15px rgba(0, 0, 0, 0.2);
            }

            .form-group {
                margin-bottom: 15px;
            }
        </style>
    </head>

    <body>
         <jsp:include page="HeaderIndex.jsp"></jsp:include>
        <center>
            <div class="login-container">
                <h2>Customer  login</h2>
                
                <form name="myform" method="post" action="validate1.jsp">
                    <table>
                        <tr>
                            <th>Enter Email ID:</th>
                            <td><input type="text" name="email" required></td>
                        </tr>
                        <tr>
                            <th>Enter Password:</th>
                            <td><input type="password" name="password" required></td>
                        </tr>
                        <tr>
                            <th>User Type:</th>
                            <td>
                                <select name="usertype" id="usertype" required>
                                    <option value="select">Select</option>
                                    <option value="Customer" selected>Customer</option>
                                </select>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                <input type="submit" value="Login">
                            </td>
                        </tr>
                    </table>
                </form>
            </div>
        </center>
        <jsp:include page="Footer.jsp"></jsp:include>
    </body>
</html>
