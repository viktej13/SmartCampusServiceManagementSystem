package com.uniserv.controller;

import java.io.IOException;
import java.sql.*;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/ResolveServlet")
public class ResolveServlet extends HttpServlet {

protected void doGet(HttpServletRequest request,
                     HttpServletResponse response)
throws IOException {

String id = request.getParameter("id");

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/uniserv?useSSL=false&serverTimezone=UTC",
"root","manager");

PreparedStatement ps = con.prepareStatement(
"UPDATE servicerequests SET status='Resolved' WHERE id=?");

ps.setInt(1, Integer.parseInt(id));

ps.executeUpdate();

con.close();

response.sendRedirect("adminDashboard.jsp");

}catch(Exception e){
e.printStackTrace();
}

}
}