<%@ page import="java.sql.*" %>

<%
try {
    int id = Integer.parseInt(request.getParameter("id"));

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/studentdb",
        "root",
        "Manvi@15"
    );

    PreparedStatement ps = con.prepareStatement(
        "DELETE FROM students WHERE id=?"
    );

    ps.setInt(1, id);
    ps.executeUpdate();

    response.sendRedirect("view.jsp");

} catch(Exception e) {
    out.println(e);
}
%>