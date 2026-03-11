package com.uniserv.controller;

import java.io.IOException;
import java.sql.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/UpdateStatusServlet")
public class UpdateStatusServlet extends HttpServlet {

protected void doGet(HttpServletRequest request,
                     HttpServletResponse response)
throws IOException {

String id = request.getParameter("id");
String status = request.getParameter("status");

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/uniserv?useSSL=false&serverTimezone=UTC",
"root","manager");

PreparedStatement ps = con.prepareStatement(
"UPDATE servicerequests SET status=? WHERE id=?");

ps.setString(1,status);
ps.setInt(2,Integer.parseInt(id));

ps.executeUpdate();

con.close();

/* redirect back to admin panel */
response.sendRedirect("adminDashboard.jsp");

}catch(Exception e){
e.printStackTrace();
}

}
}