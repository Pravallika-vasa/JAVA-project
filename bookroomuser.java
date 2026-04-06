package com.hotel;

import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/bookroomuser")
public class bookroomuser extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String roomId = request.getParameter("room_id");

        // Redirect to payment page
        response.sendRedirect("payment.jsp?room_id=" + roomId);
    }
}