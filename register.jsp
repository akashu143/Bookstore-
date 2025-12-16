<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Strict//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
    <title>New User Registration</title>
    <script language="javascript" src="js/gen_validator.js"></script>
    <link rel="stylesheet" href="css/style.css" type="text/css"/>
    <style>
         body {
                margin: 0;
                padding: 0;
                font-family: Arial, sans-serif;
                background: linear-gradient(to right, #74ebd5, #acb6e5);
            }
        .registration-container {
            width: 100%;
            max-width: 600px;
            margin: 50px auto;
            padding: 25px;
            background-color: #fff;
            border-radius: 12px;
            box-shadow: 0 12px 24px rgba(0, 0, 0, 0.1);
        }

        h1{
            text-align: center;
        }

        h1 {
            background-color: #000000;
            color: #ffffff;
            padding: 10px 0;
            border-radius: 8px 8px 0 0;
        }

       

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th {
            text-align: left;
            padding: 5px;
            font-size: 16px;
            color: #333;
        }

        td {
            padding: 5px;
        }

        input[type="text"], input[type="password"], select, textarea {
            width: 100%;
            padding: 2px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 16px;
            transition: border 0.3s ease-in-out;
        }

        input[type="text"]:focus, input[type="password"]:focus, select:focus, textarea:focus {
            border-color: #4CAF50;
            outline: none;
        }

        input[type="radio"] {
            margin-right: 8px;
        }

        textarea {
            resize: none;
        }

        input[type="submit"], input[type="reset"] {
            width: 48%;
            padding: 12px;
            margin-top: 10px;
            background-color: #4CAF50;
            color: white;
            font-size: 18px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: background-color 0.3s ease-in-out;
        }

        input[type="reset"] {
            background-color: #f44336;
        }

        input[type="submit"]:hover {
            background-color: #45a049;
        }

        input[type="reset"]:hover {
            background-color: #e53935;
        }

        .btn-group {
            text-align: center;
        }

    </style>
</head>

<body>
    <jsp:include page="HeaderIndex.jsp"></jsp:include>
    <center>
        <div class="registration-container">
            <h1>New User Registration</h1>
            

            <form name="register" action="register1.jsp" method="post">
                <table>
                    <tr>
                        <th>E-Mail ID:</th>
                        <td><input type="text" name="email" size="25" tabindex="1" required/></td>
                    </tr>
                    <tr>
                        <th>Password:</th>
                        <td><input type="password" name="password" size="25" tabindex="2" required/></td>
                    </tr>
                    <tr>
                        <th>Login Type:</th>
                        <td>
                            <select name="Login_As" tabindex="3" required>
                                <option value="Customer" selected>Customer</option>
                            </select>
                        </td>
                    </tr>
                    <tr>
                        <th>First Name:</th>
                        <td><input type="text" name="firstname" size="25" tabindex="4" required/></td>
                    </tr>
                    <tr>
                        <th>Last Name:</th>
                        <td><input type="text" name="lastname" size="25" tabindex="5" required/></td>
                    </tr>
                    <tr>
                        <th>Gender:</th>
                        <td>
                            <input type="radio" name="gender" value="male" tabindex="6" required/>Male
                            <input type="radio" name="gender" value="female" tabindex="6"/>Female
                            <input type="radio" name="gender" value="other" tabindex="6"/>Other
                        </td>
                    </tr>
                    <tr>
                        <th>Contact Number:</th>
                        <td><input type="text" name="contact" size="25" tabindex="7" required/></td>
                    </tr>
                    <tr>
                        <th>Shipping Address:</th>
                        <td><textarea rows="5" cols="25" name="address" tabindex="8" required></textarea></td>
                    </tr>
                    <tr>
                        <td colspan="2" class="btn-group">
                            <input type="submit" value="Register Me"/>
                            <input type="reset" value="Reset Me"/>
                        </td>
                    </tr>
                </table>
            </form>
        </div>
    </center>

    <!-- JavaScript Validation -->
    <script language="JavaScript" type="text/javascript">
        var frmvalidator = new Validator("register");

        frmvalidator.addValidation("email", "email");
        frmvalidator.addValidation("email", "required", "Please enter your Email ID");

        frmvalidator.addValidation("password", "required", "Please enter your Password");

        frmvalidator.addValidation("Login_As", "req", "Select proper login type");

        frmvalidator.addValidation("firstname", "req", "First Name can't be left blank");
        frmvalidator.addValidation("firstname", "alphabetic");

        frmvalidator.addValidation("lastname", "req", "Last Name can't be left blank");
        frmvalidator.addValidation("lastname", "alphabetic");

        frmvalidator.addValidation("gender", "req", "Gender cannot be left blank");

        frmvalidator.addValidation("address", "req", "Address cannot be left blank");
    </script>
    <jsp:include page="Footer.jsp"></jsp:include>
</body>
</html>
