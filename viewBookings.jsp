<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*, java.util.*" %>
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
    <title>View Bookings</title>
    <link rel="stylesheet" type="text/css" href="<%=request.getContextPath()%>/css/style.css">
    <style>
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        table th, table td { padding: 12px; text-align: center; }
        table th { background-color: #34495e; color: white; }
        table tr:nth-child(even) { background-color: #f2f2f2; }
        table tr:hover { background-color: #eaf2f8; }
        .btn { padding: 6px 12px; border-radius: 4px; color: white; text-decoration: none; margin: 2px; }
        .edit-btn { background: #3498db; }
        .delete-btn { background: #e74c3c; border: none; cursor: pointer; }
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
    <h2>Booking List</h2>

    <table>
        <tr>
            <th>ID</th>
            <th>Customer Name</th>
            <th>Room</th>
            <th>Check-In</th>
            <th>Check-Out</th>
            <th>Action</th>
        </tr>

        <%
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/hotel_db", "root", "Pawan@123");

            String sql = "SELECT b.id, c.name AS customer_name, r.room_type, r.id AS room_id, b.check_in, b.check_out " +
                         "FROM bookings b " +
                         "JOIN customers c ON b.customer_id = c.id " +
                         "JOIN rooms r ON b.room_id = r.id";

            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery(sql);

            while(rs.next()) {
        %>
        <tr>
            <td><%= rs.getInt("id") %></td>
            <td><%= rs.getString("customer_name") %></td>
            <td><%= rs.getString("room_type") + " (ID:" + rs.getInt("room_id") + ")" %></td>
            <td><%= rs.getString("check_in") %></td>
            <td><%= rs.getString("check_out") %></td>
            <td>
                <form action="CancelBookingServlet" method="post" onsubmit="return confirm('Are you sure you want to cancel this booking?');">
                    <input type="hidden" name="bookingId" value="<%= rs.getInt("id") %>">
                    <input type="submit" value="Cancel" class="delete-btn">
                </form>
            </td>
        </tr>
        <%
            }
            rs.close();
            st.close();
            con.close();
        } catch(Exception e) { e.printStackTrace(); }
        %>
    </table>

    <div style="text-align:center; margin-top:20px;">
        <a href="dashboard.jsp" class="back-link">⬅ Back to Dashboard</a>
    </div>
</div>

</body>
</html>