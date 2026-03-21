package com.bookstore;

import java.io.IOException;
import java.sql.*;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/EditBookServlet")

public class EditBookServlet extends HttpServlet {

protected void doGet(HttpServletRequest request,
HttpServletResponse response)
throws ServletException, IOException {

int id = Integer.parseInt(request.getParameter("id"));

try{

Connection con = DBConnection.getConnection();

PreparedStatement ps =
con.prepareStatement("SELECT * FROM books WHERE id=?");

ps.setInt(1,id);

ResultSet rs = ps.executeQuery();

if(rs.next()){

request.setAttribute("book", rs);

RequestDispatcher rd =
request.getRequestDispatcher("editBook.jsp");

rd.forward(request,response);

}

}catch(Exception e){
e.printStackTrace();
}

}
}