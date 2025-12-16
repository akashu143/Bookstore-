<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Customer List</title>
    <!-- Bootstrap 5 -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
<!-- Bootstrap 5 -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

<style>
    body {
        background: linear-gradient(135deg, #c3ec52, #0ba29d);
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        min-height: 100vh;
        padding: 50px 0;
    }

    h2 {
        color: #fff;
        font-weight: bold;
        text-shadow: 2px 2px 5px rgba(0,0,0,0.3);
        margin-bottom: 30px;
    }

    .table-container {
        overflow-x: auto;
    }

    .table-wrapper {
        background: rgba(255,255,255,0.95);
        padding: 25px;
        border-radius: 15px;
        box-shadow: 0px 10px 30px rgba(0,0,0,0.2);
        animation: fadeIn 1s ease-in-out;
    }

    /* Table header style */
    .table thead th {
        background: linear-gradient(45deg, #0ba29d, #45f3ff);
        color: #fff;
        position: sticky;
        top: 0;
        z-index: 1;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }

    /* Table body rows */
    .table tbody tr {
        transition: transform 0.3s, background-color 0.3s, box-shadow 0.3s;
    }

    /* Hover effect */
    .table tbody tr:hover {
        background-color: #d1f0ff;
        transform: scale(1.03);
        box-shadow: 0px 5px 15px rgba(0,0,0,0.1);
    }

    /* Alternating row colors */
    .table-striped tbody tr:nth-of-type(odd) {
        background-color: #f0f8ff;
    }

    .table-striped tbody tr:nth-of-type(even) {
        background-color: #e0f7ff;
    }

    /* Particular columns styling */
    .table tbody td:nth-child(2) { /* Email column */
        font-weight: bold;
        color: #0d6efd;
    }

    .table tbody td:nth-child(3) { /* Password column */
        font-family: monospace;
        background-color: #ffe6e6;
        color: #b30000;
    }

    .table tbody td:nth-child(7) { /* Gender column */
        font-style: italic;
        color: #ff6600;
    }

    /* Table fade-in animation */
    @keyframes fadeIn {
        0% { opacity: 0; transform: translateY(20px); }
        100% { opacity: 1; transform: translateY(0); }
    }

    /* Scrollbar customization */
    .table-container::-webkit-scrollbar {
        height: 8px;
    }

    .table-container::-webkit-scrollbar-thumb {
        background-color: #0ba29d;
        border-radius: 10px;
    }

    .table-container::-webkit-scrollbar-track {
        background-color: #e0f7ff;
    }
</style>

</head>

<body>
<div class="container mt-5 table-wrapper">
    <h2 class="mb-4 text-center">Customer List</h2>

    <div class="table-container">
        <table class="table table-bordered table-hover table-striped align-middle">
            <thead>
                <tr>
                    <th>S.NO</th>
                    <th>Email</th>
                    <th>Password</th>
                    <th>Login Type</th>
                    <th>First Name</th>
                    <th>Last Name</th>
                    <th>Gender</th>
                    <th>Contact Number</th>
                    <th>Customer Address</th>
                </tr>
            </thead>
            <tbody>
            <%
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_bookstore","root","akash");
                    Statement stmt = con.createStatement();
                    ResultSet rs = stmt.executeQuery("SELECT * FROM customer_reg1");

                    int count = 1;
                    while(rs.next()){
            %>
                <tr>
                    <td><%= count++ %></td>
                    <td><%= rs.getString("emailid") %></td>
                    <td><%= rs.getString("password") %></td>
                    <td><%= rs.getString("login_type") %></td>
                    <td><%= rs.getString("fname") %></td>
                    <td><%= rs.getString("lname") %></td>
                    <td><%= rs.getString("gender") %></td>
                    <td><%= rs.getString("contact") %></td>
                    <td><%= rs.getString("address") %></td>
                </tr>
            <%
                    }
                    con.close();
                } catch(Exception e){ out.println(e); }
            %>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>
