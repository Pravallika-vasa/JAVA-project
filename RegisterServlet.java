package com.hotel;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
            "INSERT INTO users(username,password,role) VALUES(?,?,?)");

            ps.setString(1, username);
            ps.setString(2, password);
            ps.setString(3, "USER");   // default role

            ps.executeUpdate();

            response.sendRedirect("login.jsp?register=success");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}