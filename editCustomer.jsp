<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%
String user = (String) session.getAttribute("username");
if (user == null) { response.sendRedirect("login.jsp"); return; }

String customerId = request.getParameter("id");
String name = "", email = "", contact = "", address = "", idProof = "";

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/hotel_db", "root", "Pawan@123");

    PreparedStatement pst = con.prepareStatement("SELECT * FROM customers WHERE id=?");
    pst.setString(1, customerId);
    ResultSet rs = pst.executeQuery();

    if(rs.next()) {
        name = rs.getString("name");
        email = rs.getString("email");
        contact = rs.getString("contact");
        address = rs.getString("address");
        idProof = rs.getString("id_proof");
    }

    rs.close();
    pst.close();
    con.close();
} catch(Exception e) { e.printStackTrace(); }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Customer</title>
    <link rel="stylesheet" type="text/css" href="<%=request.getContextPath()%>/css/style.css">
</head>
<body>

<div class="container">
    <h2>Edit Customer</h2>
    <form action="UpdateCustomerServlet" method="post">
        <input type="hidden" name="id" value="<%= customerId %>">

        <label>Name</label>
        <input type="text" name="name" value="<%= name %>" required>

        <label>Email</label>
        <input type="text" name="email" value="<%= email %>">

        <label>Contact</label>
        <input type="text" name="contact" value="<%= contact %>" required>

        <label>Address</label>
        <input type="text" name="address" value="<%= address %>">

        <label>ID Proof</label>
        <input type="text" name="id_proof" value="<%= idProof %>">

        <input type="submit" value="Update Customer">
    </form>

    <div style="text-align:center;">
        <a href="viewCustomers.jsp" class="back-link">⬅ Back to Customers</a>
    </div>
</div>

</body>
</html>