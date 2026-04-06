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
    <title>Book Room</title>
    <link rel="stylesheet" type="text/css" href="<%=request.getContextPath()%>/css/style.css">

</head>
<body>

<header>Hotel Management System - Book Room</header>

<div class="container">
    <h2>Book Room</h2>

    <form action="BookRoomServlet" method="post">
        <label for="customerName">Customer Name:</label>
        <input type="text" id="customerName" name="customerName" required>

        <label for="roomNumber">Room Number:</label>
        <input type="text" id="roomNumber" name="roomNumber" required>

        <label for="checkIn">Check-in Date:</label>
        <input type="date" id="checkIn" name="checkIn" required>

        <label for="checkOut">Check-out Date:</label>
        <input type="date" id="checkOut" name="checkOut" required>

        <input type="submit" value="Book Room">
    </form>

    <div style="text-align:center; margin-top:10px;">
    <a href="dashboard.jsp" class="back-link">← Back to Dashboard</a>
</div>
</div>

</body>
</html>