package com.uniserv.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/AddRequestServlet")
public class AddRequestServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            HttpSession session = request.getSession();
            String userId = (String) session.getAttribute("userId");
            String role = (String) session.getAttribute("role");

            String requestType = request.getParameter("request_type");
            String description = request.getParameter("description");

            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/uniserv?useSSL=false&serverTimezone=UTC",
                    "root",
                    "manager");

            PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO servicerequests(user_id, role, request_type, description, status) VALUES(?,?,?,?,?)");

            ps.setString(1, userId);
            ps.setString(2, role);
            ps.setString(3, requestType);
            ps.setString(4, description);
            ps.setString(5, "Pending");

            ps.executeUpdate();

            con.close();

            response.sendRedirect("success.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}