<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%
String user = (String) session.getAttribute("username");
if (user == null) {
    response.sendRedirect("login.jsp");
    return;
}

String roomId = request.getParameter("id");
String roomType = "";
int price = 0;
String status = "";

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/hotel_db", "root", "Pawan@123");

    PreparedStatement pst = con.prepareStatement("SELECT * FROM rooms WHERE id = ?");
    pst.setString(1, roomId);
    ResultSet rs = pst.executeQuery();

    if (rs.next()) {
        roomType = rs.getString("room_type");
        price = rs.getInt("price");
        status = rs.getString("status");
    }

    rs.close();
    pst.close();
    con.close();
} catch(Exception e) {
    e.printStackTrace();
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Room</title>
    <link rel="stylesheet" type="text/css" href="<%=request.getContextPath()%>/css/style.css">
    <style>
        .form-container {
            max-width: 500px;
            margin: 50px auto;
            background: #fefefe;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
        }
        h2 {
            text-align: center;
            margin-bottom: 20px;
        }
        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }
        input[type="text"], input[type="number"], select {
            width: 100%;
            padding: 10px;
            margin-bottom: 15px;
            border-radius: 6px;
            border: 1px solid #ccc;
        }
        input[type="submit"] {
            width: 100%;
            padding: 10px;
            background: #3498db;
            color: white;
            border: none;
            border-radius: 6px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
        }
        input[type="submit"]:hover {
            background: #2980b9;
        }
        .back-link {
            display: inline-block;
            margin-top: 15px;
            text-decoration: none;
            background: #95a5a6;
            color: white;
            padding: 8px 16px;
            border-radius: 5px;
        }
        .back-link:hover {
            background: #7f8c8d;
        }
    </style>
</head>
<body>

<div class="form-container">
    <h2>Edit Room</h2>
    <form action="UpdateRoomServlet" method="post">
        <input type="hidden" name="id" value="<%= roomId %>">

        <label>Room Type</label>
        <input type="text" name="room_type" value="<%= roomType %>" required>

        <label>Price</label>
        <input type="number" name="price" value="<%= price %>" required>

        <label>Status</label>
        <select name="status" required>
            <option value="Available" <%= "Available".equals(status) ? "selected" : "" %>>Available</option>
            <option value="Booked" <%= "Booked".equals(status) ? "selected" : "" %>>Booked</option>
        </select>

        <input type="submit" value="Update Room">
    </form>

    <div style="text-align:center;">
        <a href="viewRooms.jsp" class="back-link">⬅ Back to Rooms</a>
    </div>
</div>

</body>
</html>