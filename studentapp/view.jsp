<%@ page import="java.sql.*" %>

<html>
<head>
<title>Student List</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
.custom-btn {
    font-size: 14px;
    font-weight: 600;
    padding: 6px 12px;
    border-radius: 8px;
}
</style>

</head>

<body class="bg-light">

<div class="container mt-5">
<div class="card shadow p-4">

<h2 class="text-center mb-4">Student List</h2>

<table class="table table-bordered text-center">
<tr class="table-dark">
    <th>ID</th>
    <th>Name</th>
    <th>Marks</th>
    <th>Action</th>
</tr>

<%
Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/studentdb",
    "root",
    "Manvi@15"
);

Statement st = con.createStatement();
ResultSet rs = st.executeQuery("SELECT * FROM students");

while(rs.next()) {
%>

<tr>
    <td><%= rs.getInt("id") %></td>
    <td><%= rs.getString("name") %></td>
    <td><%= rs.getDouble("marks") %></td>
    <td>
        <a href="edit.jsp?id=<%= rs.getInt("id") %>&name=<%= rs.getString("name") %>&marks=<%= rs.getDouble("marks") %>" class="btn btn-warning custom-btn">Edit</a>

        <a href="delete.jsp?id=<%= rs.getInt("id") %>" class="btn btn-danger custom-btn">Delete</a>
    </td>
</tr>

<%
}
%>

</table>

<div class="text-center">
<a href="index.jsp" class="btn btn-primary custom-btn">Back</a>
</div>

</div>
</div>

</body>
</html>