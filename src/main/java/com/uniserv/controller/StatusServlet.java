package com.uniserv.controller;

import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/StatusServlet")
public class StatusServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        String user = (String) session.getAttribute("userId");

        response.setContentType("application/json");

        StringBuilder json = new StringBuilder();
        json.append("[");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/uniserv?useSSL=false&serverTimezone=UTC",
                    "root",
                    "manager");

            PreparedStatement ps = con.prepareStatement(
                    "SELECT id, status FROM servicerequests WHERE user_id=?");

            ps.setString(1, user);
            ResultSet rs = ps.executeQuery();

            boolean first = true;
            while (rs.next()) {
                if (!first) json.append(",");
                json.append("{");
                json.append("\"id\":").append(rs.getInt("id")).append(",");
                json.append("\"status\":\"").append(rs.getString("status")).append("\"");
                json.append("}");
                first = false;
            }

            json.append("]");
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        response.getWriter().print(json.toString());
    }
}