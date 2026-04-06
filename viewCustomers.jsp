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
    <title>View Customers</title>
    <link rel="stylesheet" type="text/css" href="<%=request.getContextPath()%>/css/style.css">
</head>
<body>

<div class="container">
    <h2>Customer List</h2>
    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Contact</th>
            <th>Address</th>
            <th>ID Proof</th>
            <th>Action</th>
        </tr>

        <%
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/hotel_db", "root", "Pawan@123");

            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery("SELECT * FROM customers");

            while(rs.next()) {
        %>
        <tr>
            <td><%= rs.getInt("id") %></td>
            <td><%= rs.getString("name") %></td>
            <td><%= rs.getString("email") %></td>
            <td><%= rs.getString("contact") %></td>
            <td><%= rs.getString("address") %></td>
            <td><%= rs.getString("id_proof") %></td>
            <td>
                <a href="editCustomer.jsp?id=<%= rs.getInt("id") %>" class="btn edit-btn">Edit</a>

                <form action="DeleteCustomerServlet" method="post" style="display:inline;" 
                      onsubmit="return confirm('Are you sure you want to delete this customer?');">
                    <input type="hidden" name="customerId" value="<%= rs.getInt("id") %>">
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

     <div style="text-align:center; margin-top:20px;">
        <a href="dashboard.jsp" class="btn edit-btn">⬅ Back to Dashboard</a>
    </div>
</div>

</body>
</html>