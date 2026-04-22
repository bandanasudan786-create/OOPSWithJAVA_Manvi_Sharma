<%@ page import="java.sql.*" %>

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
        "UPDATE students SET name=?, marks=? WHERE id=?"
    );

    ps.setString(1, name);
    ps.setDouble(2, marks);
    ps.setInt(3, id);

    ps.executeUpdate();

    response.sendRedirect("view.jsp");

} catch(Exception e) {
    out.println(e);
}
%>