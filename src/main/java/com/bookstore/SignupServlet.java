package com.bookstore;

import java.io.IOException;
import java.sql.*;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/SignupServlet")

public class SignupServlet extends HttpServlet {

protected void doPost(HttpServletRequest request,
HttpServletResponse response)
throws ServletException, IOException {

String username = request.getParameter("username");
String password = request.getParameter("password");

try{

Connection con = DBConnection.getConnection();

PreparedStatement ps = con.prepareStatement(
"INSERT INTO users(username,password,role) VALUES(?,?,?)");

ps.setString(1, username);
ps.setString(2, password);
ps.setString(3, "user");

ps.executeUpdate();

response.sendRedirect("login.jsp?signup=success");

}catch(Exception e){
e.printStackTrace();
response.sendRedirect("signup.jsp?error=1");
}

}
}