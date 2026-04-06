package com.hotel;

import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/paymentuser")
public class paymentuser extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String roomId = request.getParameter("room_id");
        String method = request.getParameter("method");

        // 🔥 Get logged-in username
        String name = (String) request.getSession().getAttribute("username");

        String details = "";

        if ("Card".equals(method)) {
            details = request.getParameter("card");
        } 
        else if ("UPI".equals(method)) {
            details = request.getParameter("upi");
        } 
        else if ("NetBanking".equals(method)) {
            details = request.getParameter("bank");
        }

        Connection con = null;
        PreparedStatement ps1 = null, ps2 = null, ps3 = null;
        ResultSet rs = null, generatedKeys = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/hotel_db","root","Pawan@123");

            // 🔥 1. Get room price
            ps1 = con.prepareStatement("SELECT price FROM rooms WHERE id=?");
            ps1.setInt(1, Integer.parseInt(roomId));
            rs = ps1.executeQuery();

            double amount = 0;
            if (rs.next()) {
                amount = rs.getDouble("price");
            }

            // 🔥 2. Insert payment
            ps2 = con.prepareStatement(
                "INSERT INTO payments(room_id, user_name, card_number, method, amount) VALUES(?,?,?,?,?)",
                Statement.RETURN_GENERATED_KEYS
            );

            ps2.setInt(1, Integer.parseInt(roomId));
            ps2.setString(2, name);
            ps2.setString(3, details);
            ps2.setString(4, method);
            ps2.setDouble(5, amount);

            ps2.executeUpdate();

            // 🔥 3. Get payment ID
            generatedKeys = ps2.getGeneratedKeys();
            int paymentId = 0;

            if (generatedKeys.next()) {
                paymentId = generatedKeys.getInt(1);
            }

            // 🔥 4. Update room status
            ps3 = con.prepareStatement(
                "UPDATE rooms SET status='booked' WHERE id=? AND status='available'");
            ps3.setInt(1, Integer.parseInt(roomId));
            ps3.executeUpdate();

            // 🔥 5. Redirect to success page
            response.sendRedirect("payment_successful.jsp?payment_id=" + paymentId);

        } catch (Exception e) {
            e.printStackTrace();
            response.setContentType("text/html");
            PrintWriter out = response.getWriter();
            out.println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (generatedKeys != null) generatedKeys.close(); } catch (Exception e) {}
            try { if (ps1 != null) ps1.close(); } catch (Exception e) {}
            try { if (ps2 != null) ps2.close(); } catch (Exception e) {}
            try { if (ps3 != null) ps3.close(); } catch (Exception e) {}
            try { if (con != null) con.close(); } catch (Exception e) {}
        }
    }
}