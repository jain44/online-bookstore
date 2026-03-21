package com.bookstore;

import java.io.IOException;
import java.sql.*;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/UpdateBookServlet")

public class UpdateBookServlet extends HttpServlet {

protected void doPost(HttpServletRequest request,
HttpServletResponse response)
throws ServletException, IOException {

int id = Integer.parseInt(request.getParameter("id"));

String title = request.getParameter("title");
String author = request.getParameter("author");

double price =
Double.parseDouble(request.getParameter("price"));

String category = request.getParameter("category");

int quantity =
Integer.parseInt(request.getParameter("quantity"));

try{

Connection con = DBConnection.getConnection();

PreparedStatement ps = con.prepareStatement(

"UPDATE books SET title=?,author=?,price=?,category=?,quantity=? WHERE id=?");

ps.setString(1,title);
ps.setString(2,author);
ps.setDouble(3,price);
ps.setString(4,category);
ps.setInt(5,quantity);
ps.setInt(6,id);

ps.executeUpdate();

response.sendRedirect("ViewBooksServlet");

}catch(Exception e){
e.printStackTrace();
}

}
}