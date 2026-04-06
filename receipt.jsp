<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<%
String paymentId = request.getParameter("payment_id");
%>

<!DOCTYPE html>
<html>
<head>
<title>Receipt</title>

<style>
body {
    font-family: Arial;
    background: #f4f6f9;
    text-align: center;
}

.box {
    background: white;
    width: 400px;
    margin: 50px auto;
    padding: 25px;
    border-radius: 10px;
    box-shadow: 0 0 10px rgba(0,0,0,0.2);
}

h2 {
    color: green;
}

p {
    text-align: left;
    margin: 8px 0;
}

button {
    padding: 10px;
    background: #3498db;
    color: white;
    border: none;
}
</style>

</head>

<body>

<div class="box">

<h2>✅ Payment Receipt</h2>

<%
Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try {
    Class.forName("com.mysql.cj.jdbc.Driver");

    con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/hotel_db","root","Pawan@123");

    ps = con.prepareStatement("SELECT * FROM payments WHERE id=?");
    ps.setInt(1, Integer.parseInt(paymentId));

    rs = ps.executeQuery();

    if (rs.next()) {
%>

<p><b>Receipt ID:</b> <%= rs.getInt("id") %></p>
<p><b>Room ID:</b> <%= rs.getInt("room_id") %></p>
<p><b>Name:</b> <%= rs.getString("user_name") %></p>
<p><b>Method:</b> <%= rs.getString("method") %></p>
<p><b>Amount:</b> ₹<%= rs.getDouble("amount") %></p>
<p><b>Date:</b> <%= rs.getTimestamp("payment_date") %></p>

<%
    }
} catch (Exception e) {
    out.println("Error: " + e.getMessage());
} finally {
    try { if (rs != null) rs.close(); } catch (Exception e) {}
    try { if (ps != null) ps.close(); } catch (Exception e) {}
    try { if (con != null) con.close(); } catch (Exception e) {}
}
%>

<button onclick="window.print()">🖨 Print</button>

</div>

</body>
</html>