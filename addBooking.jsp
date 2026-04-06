<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>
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
    <title>Add Booking</title>
    <link rel="stylesheet" type="text/css" href="<%=request.getContextPath()%>/css/style.css">
    <style>
        /* General Page Layout */
        body {
            font-family: "Segoe UI", Arial, sans-serif;
            background: linear-gradient(135deg, #f0f4f8, #d9e4ec);
            margin: 0;
            padding: 0;
            color: #333;
        }

        /* Container */
        .container {
            max-width: 600px;
            margin: 50px auto;
            background: #fff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.1);
        }

        /* Heading */
        .container h2 {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 25px;
            font-size: 26px;
            border-bottom: 2px solid #3498db;
            padding-bottom: 10px;
        }

        
        label {
            display: block;
            margin: 15px 0 5px;
            font-weight: bold;
            color: #34495e;
        }

        
        input[type="date"],
        select {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 14px;
            transition: border-color 0.3s ease;
        }

        input[type="date"]:focus,
        select:focus {
            border-color: #3498db;
            outline: none;
        }

        /* Submit Button */
        input[type="submit"] {
            width: 100%;
            padding: 12px;
            margin-top: 20px;
            background: #3498db;
            border: none;
            border-radius: 6px;
            color: #fff;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: background 0.3s ease;
        }

        input[type="submit"]:hover {
            background: #2980b9;
        }

        /* Back Link */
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

<div class="container">
    <h2>Add Booking</h2>
    <form action="AddBookingServlet" method="post">

        <%
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/hotel_db", "root", "Pawan@123");

            // Customer dropdown
            Statement st1 = con.createStatement();
            ResultSet rs1 = st1.executeQuery("SELECT id, name FROM customers");
        %>
        <label>Customer</label>
        <select name="customer_id" required>
            <option value="">-- Select Customer --</option>
            <%
            while(rs1.next()) {
            %>
                <option value="<%= rs1.getInt("id") %>"><%= rs1.getString("name") %></option>
            <%
            }
            rs1.close();
            st1.close();
            %>
        </select>

        <%
            // Room dropdown
            Statement st2 = con.createStatement();
            ResultSet rs2 = st2.executeQuery("SELECT id, room_type FROM rooms WHERE status='Available'");
        %>
        <label>Room</label>
        <select name="room_id" required>
            <option value="">-- Select Room --</option>
            <%
            while(rs2.next()) {
            %>
                <option value="<%= rs2.getInt("id") %>">
                    <%= rs2.getString("room_type") %> - ID: <%= rs2.getInt("id") %>
                </option>
            <%
            }
            rs2.close();
            st2.close();
            con.close();
        } catch(Exception e) {
            e.printStackTrace();
        }
        %>

        <label>Check-In Date</label>
        <input type="date" name="check_in" required>

        <label>Check-Out Date</label>
        <input type="date" name="check_out" required>

        <input type="submit" value="Add Booking">
    </form>

    <div style="text-align:center; margin-top:10px;">
    <a href="dashboard.jsp" class="back-link">← Back to Dashboard</a>
</div>
</div>

</body>
</html>