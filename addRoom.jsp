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
    <title>Add Room</title>
    <link rel="stylesheet" type="text/css" href="<%=request.getContextPath()%>/css/style.css">
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            margin: 0;
            padding: 0;
        }
        header {
            background: #3498db; /* orange theme for Add Room */
            color: white;
            padding: 20px;
            text-align: center;
            font-size: 2em;
            font-weight: bold;
            letter-spacing: 2px;
        }
        .container {
            max-width: 600px;
            margin: 40px auto;
            background: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        h2 {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 20px;
        }
        form {
            display: flex;
            flex-direction: column;
        }
        label {
            font-weight: bold;
            margin-bottom: 5px;
            color: #34495e;
        }
        input[type="text"], input[type="number"], select {
            padding: 12px;
            margin-bottom: 20px;
            border-radius: 6px;
            border: 1px solid #ccc;
            font-size: 1rem;
            transition: 0.3s;
        }
        input[type="text"]:focus, input[type="number"]:focus, select:focus {
            border-color: #d35400;
            box-shadow: 0 0 8px rgba(211,84,0,0.4);
            outline: none;
        }
        input[type="submit"] {
            padding: 14px;
            background: #3498db;
            color: white;
            font-size: 1.1rem;
            font-weight: bold;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            transition: 0.3s;
        }
        input[type="submit"]:hover {
            background: #3498db;
            transform: translateY(-2px);
        }
        .back-link {
            display: inline-block;
            margin-top: 20px;
            text-decoration: none;
            background: #3498db;
            color: white;
            padding: 10px 18px;
            border-radius: 5px;
            font-weight: bold;
        }
        .back-link:hover {
            background: #2980b9;
        }
    </style>
</head>
<body>

<header>Hotel Management System - Add Room</header>

<div class="container">
    <h2>Add New Room</h2>

    <form action="AddRoomServlet" method="post">
        <label for="roomNumber">Room Number:</label>
        <input type="text" id="roomNumber" name="roomNumber" required>

        <label for="roomType">Room Type:</label>
        <select id="roomType" name="roomType">
            <option>Single</option>
            <option>Double</option>
            <option>Deluxe</option>
        </select>

        <label for="price">Price:</label>
        <input type="number" id="price" name="price" required>

        <label for="status">Status:</label>
        <select id="status" name="status">
            <option>Available</option>
            <option>Booked</option>
        </select>

        <input type="submit" value="Add Room">
        
        <div style="text-align:center; margin-top:10px;">
        <a href="dashboard.jsp" class="back-link">⬅ Back to Dashboard</a>
    </div>
    </form>
</div>

</body>
</html>