package com.hotel;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/DeleteRoomServlet")
public class DeleteRoomServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        String roomId = request.getParameter("roomId");

        Connection con = null;
        PreparedStatement pst = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/hotel_db", "root", "Pawan@123"); // replace with your DB

            pst = con.prepareStatement("DELETE FROM rooms WHERE id = ?");
            pst.setString(1, roomId);
            int row = pst.executeUpdate();

            if (row > 0) {
                response.sendRedirect("viewRooms.jsp"); // back to rooms page
            } else {
                response.getWriter().println("Error: Could not delete room.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println(e);
        } finally {
            try { if(pst != null) pst.close(); } catch(Exception e) {}
            try { if(con != null) con.close(); } catch(Exception e) {}
        }
    }
}