package com.hotel;

import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/reviewuser")
public class reviewuser extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String roomId = request.getParameter("room_id");
        String user = request.getParameter("user");
        String rating = request.getParameter("rating");
        String comment = request.getParameter("comment");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/hotel_db", "root", "Pawan@123");

            String query = "INSERT INTO reviews(room_id, user_name, rating, comment) VALUES(?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, Integer.parseInt(roomId));
            ps.setString(2, user);
            ps.setInt(3, Integer.parseInt(rating));
            ps.setString(4, comment);

            ps.executeUpdate();

            response.sendRedirect("viewroomuser");

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}