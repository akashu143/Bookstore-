<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Books to Portal</title>

    <!-- External CSS -->
    <link rel="stylesheet" href="css/style.css" type="text/css">

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(to right, #f8f9fd, #dbeafe);
            margin: 0;
            padding: 0;
        }

        .form-container {
            max-width: 700px;
            margin: 50px auto;
            padding: 40px;
            background-color: #fff;
            border-radius: 15px;
            box-shadow: 0 12px 30px rgba(0, 0, 0, 0.1);
        }

        fieldset {
            border: none;
        }

        legend {
            font-size: 24px;
            font-weight: 600;
            color: #333;
            margin-bottom: 20px;
        }

        table {
            width: 100%;
            border-spacing: 15px;
        }

        th {
            text-align: left;
            font-weight: 500;
            color: #444;
        }

        input[type="text"],
        select {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 14px;
        }

        input[type="submit"],
        input[type="reset"] {
            padding: 10px 20px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            margin-top: 20px;
            cursor: pointer;
        }

        input[type="submit"] {
            background-color: #1976d2;
            color: #fff;
        }

        input[type="submit"]:hover {
            background-color: #155fa0;
        }

        input[type="reset"] {
            background-color: #f44336;
            color: #fff;
            margin-left: 15px;
        }

        input[type="reset"]:hover {
            background-color: #d32f2f;
        }

        @media (max-width: 768px) {
            .form-container {
                margin: 20px;
                padding: 20px;
            }

            legend {
                font-size: 20px;
            }
        }
    </style>
</head>

<body>
    <jsp:include page="HeaderIndex.jsp"></jsp:include>

    <div class="form-container">
        <form name="myform" method="post" action="AddBooks1.jsp">
            <fieldset>
                <legend> Add Book Information</legend>
                <table>
                    <tr>
                        <th>ISBN No.:</th>
                        <td><input type="text" name="isbn" required></td>
                    </tr>
                    <tr>
                        <th>Book Category:</th>
                        <td>
                            <select name="Category" id="cat" required>
                                <option value="academic">Academic</option>
                                <option value="mystery">Mystery</option>
                                <option value="romance">Romance</option>
                                <option value="thrillers">Thrillers</option>
                                <option value="poetry">Poetry</option>
                            </select>
                        </td>
                    </tr>
                    <tr>
                        <th>Book Title:</th>
                        <td><input type="text" name="btitle" required></td>
                    </tr>
                    <tr>
                        <th>Author:</th>
                        <td><input type="text" name="author" required></td>
                    </tr>
                    <tr>
                        <th>Publisher:</th>
                        <td>
                            <select name="Publisher" id="publisher" required>
                                <option value="Delhipublisherhouse">Delhi Publisher House</option>
                            </select>
                        </td>
                    </tr>
                    <tr>
                        <th>Quantity:</th>
                        <td><input type="text" name="qty" required></td>
                    </tr>
                    <tr>
                        <th>First Published:</th>
                        <td>
                            <select name="FirstPublished" id="fpublish" required>
                                <% for (int year = 2000; year <= 2026; year++) { %>
                                    <option value="<%=year%>"><%=year%></option>
                                <% } %>
                            </select>
                        </td>
                    </tr>
                    <tr>
                        <th>Edition:</th>
                        <td>
                            <select name="Edition" id="edition" required>
                                <% for (int i = 1; i <= 10; i++) { %>
                                    <option value="<%=i%>th"><%=i%>th</option>
                                <% } %>
                            </select>
                        </td>
                    </tr>
                    <tr>
                        <th>Price (INR):</th>
                        <td><input type="text" name="price" required></td>
                    </tr>
                    <tr>
                        <th>Discount (%):</th>
                        <td><input type="text" name="discount" required></td>
                    </tr>
                    <tr>
                        <td colspan="2" style="text-align: center;">
                            <input type="submit" value="Add Book">
                            <input type="reset" value="Reset">
                        </td>
                    </tr>
                </table>
            </fieldset>
        </form>
    </div>

    <jsp:include page="Footer.jsp" />
</body>
</html>
