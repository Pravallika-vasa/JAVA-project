package com.hotel;

import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/ViewRoomsServlet")
public class ViewRoomsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<String[]> roomList = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement("SELECT * FROM rooms");
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                String[] room = new String[5];
                room[0] = rs.getString("id");
                room[1] = rs.getString("room_number");
                room[2] = rs.getString("room_type");
                room[3] = rs.getString("price");
                room[4] = rs.getString("status");

                roomList.add(room);
            }

            request.setAttribute("rooms", roomList);
            request.getRequestDispatcher("viewRooms.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}