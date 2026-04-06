<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<%
String user = (String) session.getAttribute("username");

if(user == null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<title>My Bookings</title>

<style>
body { font-family: Arial; background:#f4f6f9; text-align:center; }

h2 { margin-top:20px; }

table {
    margin:auto;
    border-collapse: collapse;
    width:90%;
    background:white;
    box-shadow:0 0 10px rgba(0,0,0,0.1);
}

th {
    background:#3498db;
    color:white;
    padding:12px;
}

td {
    padding:10px;
    border-bottom:1px solid #ddd;
}

tr:hover {
    background:#f1f1f1;
}
</style>

</head>
<body>

<h2>📖 My Bookings</h2>

<table>
<tr>
<th>ID</th>
<th>Room</th>
<th>Method</th>
<th>Amount</th>
<th>Date</th>
</tr>

<%
Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/hotel_db","root","Pawan@123");

// 🔥 Filter by logged-in user
PreparedStatement ps = con.prepareStatement(
    "SELECT * FROM payments WHERE user_name=? ORDER BY id DESC");

ps.setString(1, user);

ResultSet rs = ps.executeQuery();

boolean found = false;

while(rs.next()){
    found = true;
%>

<tr>
<td><%= rs.getInt("id") %></td>
<td><%= rs.getInt("room_id") %></td>
<td><%= rs.getString("method") %></td>
<td style="color:green;">₹<%= rs.getDouble("amount") %></td>
<td><%= rs.getTimestamp("payment_date") %></td>
</tr>

<%
}

if(!found){
%>
<tr><td colspan="5">No bookings found</td></tr>
<%
}

con.close();
%>

</table>

</body>
</html>