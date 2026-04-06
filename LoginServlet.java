package com.hotel;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String role = request.getParameter("role");   // role from login page

        try {

            Connection con = DBConnection.getConnection();

            HttpSession session = request.getSession();

            // 🔹 ADMIN LOGIN
            if(role.equals("ADMIN")) {

                PreparedStatement ps = con.prepareStatement(
                        "SELECT * FROM admin WHERE username=? AND password=?");

                ps.setString(1, username);
                ps.setString(2, password);

                ResultSet rs = ps.executeQuery();

                if(rs.next()) {

                    session.setAttribute("username", username);
                    session.setAttribute("role", "ADMIN");

                    response.sendRedirect("dashboard.jsp");
                    return;
                }

            }

            // 🔹 USER LOGIN
            else if(role.equals("USER")) {

                PreparedStatement ps = con.prepareStatement(
                        "SELECT * FROM users WHERE username=? AND password=?");

                ps.setString(1, username);
                ps.setString(2, password);

                ResultSet rs = ps.executeQuery();

                if(rs.next()) {

                    session.setAttribute("username", username);
                    session.setAttribute("role", "USER");

                    response.sendRedirect("userDashboard.jsp");
                    return;
                }
            }

            // 🔹 LOGIN FAILED
            response.sendRedirect("login.jsp?error=1");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}