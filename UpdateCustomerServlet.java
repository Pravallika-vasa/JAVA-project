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

@WebServlet("/UpdateCustomerServlet")
public class UpdateCustomerServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String id = request.getParameter("id");
		String name = request.getParameter("name");
		String email = request.getParameter("email");
		String contact = request.getParameter("contact");
		String address = request.getParameter("address");
		String idProof = request.getParameter("id_proof");

		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/hotel_db", "root", "Pawan@123");

			PreparedStatement pst = con.prepareStatement(
					"UPDATE customers SET name=?, email=?, contact=?, address=?, id_proof=? WHERE id=?");
			pst.setString(1, name);
			pst.setString(2, email);
			pst.setString(3, contact);
			pst.setString(4, address);
			pst.setString(5, idProof);
			pst.setString(6, id);

			pst.executeUpdate();
			pst.close();
			con.close();

			response.sendRedirect("viewCustomers.jsp");
		} catch (Exception e) {
			e.printStackTrace();
			response.getWriter().println(e);
		}
	}
}