<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<%
Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/hotel_db","root","Pawan@123");

// 🔥 Total Revenue
Statement st1 = con.createStatement();
ResultSet rs1 = st1.executeQuery("SELECT SUM(amount) AS total FROM payments");

double totalRevenue = 0;
if(rs1.next()){
    totalRevenue = rs1.getDouble("total");
}

// 🔥 Payment Records
Statement st = con.createStatement();
ResultSet rs = st.executeQuery("SELECT * FROM payments ORDER BY id DESC");
%>

<!DOCTYPE html>
<html>
<head>
<title>Payment Records</title>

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
    background:#27ae60;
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

.revenue-box {
    background: linear-gradient(45deg, #27ae60, #2ecc71);
    color: white;
    width: 300px;
    margin: 20px auto;
    padding: 20px;
    border-radius: 10px;
    box-shadow: 0 4px 10px rgba(0,0,0,0.2);
}

.revenue-box h1 {
    margin: 10px 0;
    font-size: 32px;
}
</style>

</head>
<body>

<div class="revenue-box">
    <h3>Total Revenue</h3>
    <h1>₹ <%= totalRevenue %></h1>
</div>

<h2>📺 Payment Records</h2>

<table>
<tr>
<th>ID</th>
<th>Room No</th>
<th>User</th>
<th>Method</th>
<th>Amount</th>
<th>Date</th>
</tr>

<%
boolean found = false;

while(rs.next()){
    found = true;
%>
<tr>
<td><%= rs.getInt("id") %></td>
<td><%= rs.getInt("room_id") %></td>
<td><%= rs.getString("user_name") %></td>
<td><%= rs.getString("method") %></td>
<td>₹<%= rs.getDouble("amount") %></td>
<td><%= rs.getTimestamp("payment_date") %></td>
</tr>
<%
}

if(!found){
%>
<tr><td colspan="6">No payment records found</td></tr>
<%
}
%>

</table>

</body>
</html>