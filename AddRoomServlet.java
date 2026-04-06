package com.hotel;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/AddRoomServlet")
public class AddRoomServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String roomNumber = request.getParameter("roomNumber");
        String roomType = request.getParameter("roomType");
        String price = request.getParameter("price");
        String status = request.getParameter("status");

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO rooms (room_number, room_type, price, status) VALUES (?, ?, ?, ?)");

            ps.setString(1, roomNumber);
            ps.setString(2, roomType);
            ps.setDouble(3, Double.parseDouble(price));
            ps.setString(4, status);

            ps.executeUpdate();

            response.getWriter().println("Room Added Successfully!");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}