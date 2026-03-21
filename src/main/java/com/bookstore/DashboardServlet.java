package com.bookstore;

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/DashboardServlet")
public class DashboardServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                    "SELECT COUNT(*) FROM books");

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                request.setAttribute("totalBooks", rs.getInt(1));
            }

            RequestDispatcher rd =
                    request.getRequestDispatcher("dashboard.jsp");

            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}