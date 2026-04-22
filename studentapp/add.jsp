<%@ page import="java.sql.*" %>

<html>
<head>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
.custom-btn {
    font-size: 16px;
    font-weight: 600;
    padding: 10px 20px;
    border-radius: 8px;
}
</style>
</head>

<body class="bg-light">

<div class="container mt-5">
<div class="card shadow p-4 text-center">

<%
try {
    int id = Integer.parseInt(request.getParameter("id"));
    String name = request.getParameter("name");
    double marks = Double.parseDouble(request.getParameter("marks"));

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/studentdb",
        "root",
        "Manvi@15"
    );

    PreparedStatement ps = con.prepareStatement(
        "INSERT INTO students VALUES (?, ?, ?)"
    );

    ps.setInt(1, id);
    ps.setString(2, name);
    ps.setDouble(3, marks);

    ps.executeUpdate();

    out.println("<h3 class='text-success'>Student Added Successfully!</h3>");

} catch(Exception e) {
    out.println("<h3 class='text-danger'>" + e + "</h3>");
}
%>

<br>
<a href="index.jsp" class="btn btn-primary custom-btn">Back</a>

</div>
</div>

</body>
</html>