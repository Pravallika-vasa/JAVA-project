package com.hotel;

import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/viewroomuser")
public class viewroomuser extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8"); // ✅ fix emoji issue
        PrintWriter out = response.getWriter();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/hotel_db", "root", "Pawan@123");

            String query = "SELECT * FROM rooms WHERE status='available'";
            PreparedStatement ps = con.prepareStatement(query);
            ResultSet rs = ps.executeQuery();

            // HTML START
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Available Rooms</title>");

            out.println("<style>");
            out.println("body { font-family: Arial; background:#f4f6f9; text-align:center; }");
            out.println("h2 { color:#333; }");

            out.println("table { margin:auto; border-collapse: collapse; width:90%; background:white; box-shadow:0 0 10px rgba(0,0,0,0.1);} ");
            out.println("th { background:#007BFF; color:white; padding:12px; }");
            out.println("td { padding:10px; border-bottom:1px solid #ddd; }");
            out.println("tr:hover { background:#f1f1f1; }");

            out.println("img { border-radius:8px; }");

            out.println(".btn { padding:6px 12px; background:green; color:white; border:none; border-radius:5px; cursor:pointer; }");
            out.println(".btn:hover { background:darkgreen; }");

            out.println("</style>");
            out.println("</head>");
            out.println("<body>");

            out.println("<h2>Available Rooms</h2>");

            out.println("<table>");
            out.println("<tr><th>ID</th><th>Image</th><th>Room No</th><th>Type</th><th>Price</th><th>Rating</th><th>Action</th></tr>");

            boolean found = false;

            while (rs.next()) {
                found = true;

                int id = rs.getInt("id");
                String roomNo = rs.getString("room_number");
                String type = rs.getString("room_type");
                double price = rs.getDouble("price");

                // 🔥 Dynamic Image Based on Type
                String img = "images/standard.jpg";
                if(type.equalsIgnoreCase("AC")) {
                    img = "images/ac.jpg";
                } else if(type.equalsIgnoreCase("Deluxe")) {
                    img = "images/deluxe.jpg";
                } else if(type.equalsIgnoreCase("Double")) {
                    img = "images/double.jpg";
                }

                // ⭐ Rating (Static for now)
                int rating = 4;
                String stars = "";
                for(int i=1; i<=5; i++){
                    if(i <= rating){
                        stars += "&#9733;";  // ★
                    } else {
                        stars += "&#9734;";  // ☆
                    }
                }

                out.println("<tr>");
                out.println("<td>" + id + "</td>");
                out.println("<td><img src='" + img + "' width='80'></td>");
                out.println("<td>" + roomNo + "</td>");
                out.println("<td>" + type + "</td>");
                out.println("<td style='color:green;font-weight:bold;'>₹" + price + "</td>");
                out.println("<td style='color:orange;font-size:18px;'>" + stars + "</td>");

                // ✅ Book Button
                out.println("<td>");
                out.println("<form action='bookroomuser' method='get'>");
                out.println("<input type='hidden' name='room_id' value='" + id + "'>");
                out.println("<button class='btn'>Book</button>");
                out.println("</form>");
                out.println("</td>");

                out.println("</tr>");
            }

            if (!found) {
                out.println("<tr><td colspan='7'>No rooms found</td></tr>");
            }

            out.println("</table>");
            out.println("</body>");
            out.println("</html>");

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
            out.println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
        }
    }
}