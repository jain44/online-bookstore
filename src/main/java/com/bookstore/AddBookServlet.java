package com.bookstore;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/AddBookServlet")
public class AddBookServlet extends HttpServlet {

protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

    String title = request.getParameter("title");
    String author = request.getParameter("author");
    double price = Double.parseDouble(request.getParameter("price"));
    String category = request.getParameter("category");
    int quantity = Integer.parseInt(request.getParameter("quantity"));

    try {

        Connection con = DBConnection.getConnection();

        PreparedStatement ps = con.prepareStatement(
        "insert into books(title,author,price,category,quantity) values(?,?,?,?,?)");

        ps.setString(1, title);
        ps.setString(2, author);
        ps.setDouble(3, price);
        ps.setString(4, category);
        ps.setInt(5, quantity);

        ps.executeUpdate();

        response.sendRedirect("ViewBooksServlet");

    } catch(Exception e) {
        e.printStackTrace();
    }
}
}