<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%
String user = (String) session.getAttribute("username");
if (user == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Admin Dashboard</title>

<style>
body {
    margin: 0;
    padding: 0;
    font-family: 'Segoe UI', sans-serif;

    /* 🔥 Background Image */
    background: url('images/Reception.jpg');
    background-size: cover;
    background-position: center;
}

/* 🔥 Light overlay */
body::before{
    content:"";
    position:fixed;
    width:100%;
    height:100%;
    background: rgba(255,255,255,0.8);
    z-index: -1;
}

/* Header */
header {
    background: linear-gradient(90deg, #3498db, #6dd5fa);
    color: white;
    padding: 20px;
    display: flex;
    align-items: center;
    justify-content: center;
    position: relative;
    box-shadow: 0 2px 8px rgba(0,0,0,0.2);
}

header h1 {
    margin: 0;
    font-size: 26px;
    letter-spacing: 1px;
}

/* Logout */
.logout-btn {
    position: absolute;
    right: 20px;
    background: #e74c3c;
    color: white;
    padding: 8px 15px;
    border-radius: 6px;
    text-decoration: none;
    font-weight: bold;
}

.logout-btn:hover {
    background: #c0392b;
}

/* Container */
.container {
    max-width: 1100px;
    margin: 40px auto;
    padding: 30px;
    text-align: center;
}

/* Welcome */
h2 {
    color: #2c3e50;
}

/* Cards */
.card-container {
    display: flex;
    flex-wrap: wrap;
    justify-content: center;
    gap: 25px;
    margin-top: 30px;
}

.card {
    width: 220px;
    padding: 25px;

    /* 🔥 Modern card */
    background: rgba(255,255,255,0.9);
    border-radius: 12px;

    box-shadow: 0 6px 15px rgba(0,0,0,0.2);

    text-decoration: none;
    color: #2c3e50;
    font-weight: bold;

    transition: 0.3s;
}

/* Hover Effect */
.card:hover {
    transform: translateY(-8px) scale(1.03);
    background: #3498db;
    color: white;
}

/* Icons spacing */
.card span {
    display: block;
    font-size: 28px;
    margin-bottom: 10px;
}
</style>

</head>

<body>

<header>
    <h1>🏨 Hotel Management System - Admin Dashboard</h1>
    <a href="logout.jsp" class="logout-btn">Logout</a>
</header>

<div class="container">
    <h2>Welcome, <%= user %> 👋</h2>

    <div class="card-container">

        <a href="addRoom.jsp" class="card">
            <span>➕</span>
            Add Room
        </a>

        <a href="ViewRoomsServlet" class="card">
            <span>🏨</span>
            View Rooms
        </a>

        <a href="addBooking.jsp" class="card">
            <span>📅</span>
            Book Room
        </a>

        <a href="ViewBookingsServlet" class="card">
            <span>📖</span>
            View Bookings
        </a>

        <a href="addCustomer.jsp" class="card">
            <span>👤</span>
            Add Customers
        </a>

        <a href="viewCustomers.jsp" class="card">
            <span>🧾</span>
            View Customers
        </a>

        <a href="viewPayments.jsp" class="card">
            <span>💳</span>
            Payment Records
        </a>

    </div>
</div>

</body>
</html>