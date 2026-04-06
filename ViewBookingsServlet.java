package com.hotel;

import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/ViewBookingsServlet")
public class ViewBookingsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<String[]> bookingList = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement("SELECT * FROM bookings");
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                String[] booking = new String[5];
                booking[0] = rs.getString("id");
                booking[1] = rs.getString("customer_id");
                booking[2] = rs.getString("room_id");
                booking[3] = rs.getString("check_in");
                booking[4] = rs.getString("check_out");

                bookingList.add(booking);
            }

            request.setAttribute("bookings", bookingList);
            request.getRequestDispatcher("viewBookings.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}