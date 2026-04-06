<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>

<%
String roomId = request.getParameter("room_id");
%>

<!DOCTYPE html>
<html>
<head>
<title>Payment</title>

<style>
body {
    font-family: Arial;
    background: #f4f6f9;
    text-align: center;
}

.box {
    background: white;
    padding: 30px;
    width: 420px;
    margin: 60px auto;
    box-shadow: 0 0 15px rgba(0,0,0,0.2);
    border-radius: 10px;
}

input, select {
    width: 90%;
    padding: 10px;
    margin: 10px;
}

button {
    padding: 10px 20px;
    background: green;
    color: white;
    border: none;
    border-radius: 5px;
    cursor: pointer;
}

.qr, .upi-box, .card-box, .netbanking-box {
    display: none;
}
</style>

<script>
function showPaymentFields() {
    let method = document.getElementById("method").value;

    document.getElementById("cardBox").style.display = "none";
    document.getElementById("upiBox").style.display = "none";
    document.getElementById("netBox").style.display = "none";
    document.getElementById("qrBox").style.display = "none";

    if(method === "Card"){
        document.getElementById("cardBox").style.display = "block";
    }
    else if(method === "UPI"){
        document.getElementById("upiBox").style.display = "block";
        document.getElementById("qrBox").style.display = "block";
    }
    else if(method === "NetBanking"){
        document.getElementById("netBox").style.display = "block";
    }
}
</script>

</head>

<body>

<div class="box">

<%
if(roomId != null){
    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try{
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/hotel_db","root","Pawan@123");

        ps = con.prepareStatement("SELECT * FROM rooms WHERE id=?");
        ps.setInt(1, Integer.parseInt(roomId));
        rs = ps.executeQuery();

        if(rs.next()){
%>

    <h3>Room Details</h3>
    <p><b>Room No:</b> <%= rs.getString("room_number") %></p>
    <p><b>Type:</b> <%= rs.getString("room_type") %></p>
    <p><b>Price:</b> ₹<%= rs.getDouble("price") %></p>

<%
        }
    } catch(Exception e){
        out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
    } finally {
        if(rs != null) rs.close();
        if(ps != null) ps.close();
        if(con != null) con.close();
    }
}
%>

<h2>💳 Payment</h2>

<form action="paymentuser" method="post">

<input type="hidden" name="room_id" value="<%= roomId %>">

<select name="method" id="method" onchange="showPaymentFields()" required>
    <option value="">-- Select Payment Method --</option>
    <option value="Card">Credit/Debit Card</option>
    <option value="UPI">UPI / QR</option>
    <option value="NetBanking">Net Banking</option>
</select>

<!-- CARD -->
<div id="cardBox" class="card-box">
    <input type="text" name="name" placeholder="Card Holder Name">
    <input type="text" name="card" placeholder="Card Number">
</div>

<!-- UPI -->
<div id="upiBox" class="upi-box">
    <input type="text" name="upi" placeholder="Enter UPI ID (example@upi)">
</div>

<!-- QR -->
<div id="qrBox" class="qr">
    <p>Scan QR to Pay</p>
    <img src="images/qr.png" width="150">
</div>

<!-- NET BANKING -->
<div id="netBox" class="netbanking-box">
    <select name="bank">
        <option>Select Bank</option>
        <option>SBI</option>
        <option>HDFC</option>
        <option>ICICI</option>
        <option>Axis Bank</option>
    </select>
</div>

<br>
<button type="submit">Pay Now</button>

</form>

</div>

</body>
</html>