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
    <title>View Rooms</title>
    <link rel="stylesheet" type="text/css" href="<%=request.getContextPath()%>/css/style.css">
    <style>
        .container {
            max-width: 1000px;
            margin: 40px auto;
            background: #fefefe;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
        }
        h2 {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 20px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin: 0 auto;
        }
        table th, table td {
            padding: 12px 15px;
            text-align: center;
        }
        table th {
            background-color: #5563DE;
            color: white;
        }
        table tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        table tr:hover {
            background-color: #e0e7ff;
            transform: scale(1.01);
            transition: 0.3s;
        }
        .btn {
            padding: 6px 12px;
            border-radius: 5px;
            color: white;
            border: none;
            cursor: pointer;
            font-weight: bold;
            text-decoration: none;
            transition: 0.3s;
        }
        .edit-btn {
            background: #3498db;
        }
        .edit-btn:hover {
            background: #2980b9;
            transform: translateY(-2px);
        }
        .delete-btn {
            background: #e74c3c;
        }
        .delete-btn:hover {
            background: #c0392b;
            transform: translateY(-2px);
        }
        .status-available {
            color: green;
            font-weight: bold;
        }
        .status-booked {
            color: red;
            font-weight: bold;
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

<div class="container">
    <h2>Room List</h2>

    <table>
        <tr>
            <th>Room ID</th>
            <th>Room Type</th>
            <th>Price</th>
            <th>Status</th>
            <th>Action</th>
        </tr>

        <%
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/hotel_db", "root", "Pawan@123");

            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery("SELECT * FROM rooms");

            while(rs.next()) {
        %>
        <tr>
            <td><%= rs.getInt("id") %></td>
            <td><%= rs.getString("room_type") %></td>
            <td><%= rs.getInt("price") %></td>
            <td>
                <% if("Available".equalsIgnoreCase(rs.getString("status"))) { %>
                    <span class="status-available">Available</span>
                <% } else { %>
                    <span class="status-booked">Booked</span>
                <% } %>
            </td>
            <td>
                <!-- Edit button -->
                <a href="editRoom.jsp?id=<%= rs.getInt("id") %>" class="btn edit-btn">Edit</a>

                <!-- Delete button -->
                <form action="DeleteRoomServlet" method="post" style="display:inline;" 
                      onsubmit="return confirm('Are you sure you want to delete this room?');">
                    <input type="hidden" name="roomId" value="<%= rs.getInt("id") %>">
                    <input type="submit" value="Delete" class="btn delete-btn">
                </form>
            </td>
        </tr>
        <%
            }
            rs.close();
            st.close();
            con.close();
        } catch(Exception e) {
            e.printStackTrace();
        }
        %>
    </table>

    <div style="text-align:center;">
        <a href="dashboard.jsp" class="back-link">⬅ Back to Dashboard</a>
    </div>
</div>

</body>
</html>