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

@WebServlet("/AddBookingServlet")
public class AddBookingServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String customerId = request.getParameter("customer_id"); // dropdown value
		String roomId = request.getParameter("room_id"); // dropdown value
		String checkIn = request.getParameter("check_in");
		String checkOut = request.getParameter("check_out");

		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/hotel_db", "root", "Pawan@123");

			// Insert booking
			PreparedStatement pst = con.prepareStatement(
					"INSERT INTO bookings(customer_id, room_id, check_in, check_out) VALUES(?,?,?,?)");
			pst.setInt(1, Integer.parseInt(customerId));
			pst.setInt(2, Integer.parseInt(roomId));
			pst.setString(3, checkIn);
			pst.setString(4, checkOut);
			pst.executeUpdate();

			// Update room status to Booked
			PreparedStatement pst2 = con.prepareStatement("UPDATE rooms SET status='Booked' WHERE id=?");
			pst2.setString(1, roomId);
			pst2.executeUpdate();

			pst.close();
			pst2.close();
			con.close();

			response.sendRedirect("viewBookings.jsp");
		} catch (Exception e) {
			e.printStackTrace();
			response.getWriter().println(e);
		}
	}
}