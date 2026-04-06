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

@WebServlet("/CancelBookingServlet")
public class CancelBookingServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String bookingId = request.getParameter("bookingId");

		Connection con = null;
		PreparedStatement pst = null;

		try {
			// Load JDBC driver
			Class.forName("com.mysql.cj.jdbc.Driver");

			// Connect to your database (change user/password)
			con = DriverManager.getConnection("jdbc:mysql://localhost:3306/hotel_db", "root", "Pawan@123");

			// Delete the booking from table
			pst = con.prepareStatement("DELETE FROM bookings WHERE id = ?");
			pst.setString(1, bookingId);
			int row = pst.executeUpdate();

			if (row > 0) {
				// Success → go back to view bookings page
				response.sendRedirect("viewBookings.jsp");
			} else {
				response.getWriter().println("Error: Could not cancel booking.");
			}

		} catch (Exception e) {
			e.printStackTrace();
			response.getWriter().println(e);
		} finally {
			try {
				if (pst != null)
					pst.close();
			} catch (Exception e) {
			}
			try {
				if (con != null)
					con.close();
			} catch (Exception e) {
			}
		}
	}
}