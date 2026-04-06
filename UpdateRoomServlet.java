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

@WebServlet("/UpdateRoomServlet")
public class UpdateRoomServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String id = request.getParameter("id");
		String roomType = request.getParameter("room_type");
		String price = request.getParameter("price");
		String status = request.getParameter("status");

		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/hotel_db", "root", "Pawan@123");

			PreparedStatement pst = con.prepareStatement("UPDATE rooms SET room_type=?, price=?, status=? WHERE id=?");
			pst.setString(1, roomType);
			pst.setString(2, price);
			pst.setString(3, status);
			pst.setString(4, id);

			pst.executeUpdate();

			pst.close();
			con.close();

			response.sendRedirect("viewRooms.jsp"); // back to rooms list
		} catch (Exception e) {
			e.printStackTrace();
			response.getWriter().println(e);
		}
	}
}