<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>View Books</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>

<body class="bg-light">
    
<div class="container mt-5">
    <h2 class="mb-4 text-center">All Books</h2>
    <table class="table table-bordered table-striped shadow-sm bg-white">
        <thead class="table-dark">
            <tr>
                <th>S.NO</th>
                <th>ISBN</th>
                <th>Category</th>
                <th>Title</th>
                <th>Author</th>
                <th>Publisher</th>
                <th>Quantity</th>
                <th>First Published</th>
                <th>Edition</th>
                <th>Price (INR)</th>
                <th>Discount (%)</th>
            </tr>
        </thead>
        <tbody>
        <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_bookstore","root","akash");
                Statement stmt = con.createStatement();
                ResultSet rs = stmt.executeQuery("SELECT * FROM books");

                int count = 1;
                while(rs.next()){
        %>
            <tr>
                <td><%= count++ %></td>
                <td><%= rs.getString("isbn_no") %></td>
                <td><%= rs.getString("bookcat") %></td>
                <td><%= rs.getString("btitle") %></td>
                <td><%= rs.getString("author") %></td>
                <td><%= rs.getString("publisher") %></td>
                <td><%= rs.getInt("qty") %></td>
                <td><%= rs.getInt("firstpub") %></td>
                <td><%= rs.getString("edition") %></td>
                <td><%= rs.getDouble("price") %></td>
                <td><%= rs.getDouble("discount_percent") %></td>
            </tr>
        <%
                }
                con.close();
            } catch(Exception e){ out.println(e); }
        %>
        </tbody>
    </table>
</div>
</body>
</html>
