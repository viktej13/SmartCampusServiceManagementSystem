package com.uniserv.controller;

import com.uniserv.util.PasswordUtil;
import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String userId = request.getParameter("userId");
        String password = request.getParameter("password");
        String role = request.getParameter("role");

        if (userId == null || password == null || role == null ||
            userId.trim().isEmpty() || password.trim().isEmpty()) {

            response.sendRedirect("index.jsp?error=empty");
            return;
        }

        try {

            userId = userId.trim().toUpperCase();
            password = password.trim();
            String hashedPassword = PasswordUtil.hashPassword(password);

            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/uniserv?useSSL=false&serverTimezone=UTC",
                    "root", "manager");

            PreparedStatement ps;

            // STUDENT LOGIN
            if ("student".equals(role)) {

                ps = con.prepareStatement(
                    "SELECT * FROM users WHERE roll_no=? AND password=? AND role='student'");
                ps.setString(1, userId);
                ps.setString(2, hashedPassword);

            }

            // FACULTY LOGIN
            else if ("faculty".equals(role)) {

                ps = con.prepareStatement(
                    "SELECT * FROM users WHERE emp_id=? AND password=? AND role='faculty'");
                ps.setString(1, userId);
                ps.setString(2, hashedPassword);

            }

            // ADMIN LOGIN
            else {

                ps = con.prepareStatement(
                    "SELECT * FROM users WHERE emp_id=? AND password=? AND role='admin'");
                ps.setString(1, userId);
                ps.setString(2, hashedPassword);

            }

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                HttpSession session = request.getSession();
                session.setAttribute("userId", userId);
                session.setAttribute("role", role);

                session.setMaxInactiveInterval(300);

                // redirect based on role
                if ("admin".equals(role)) {
                    response.sendRedirect("adminDashboard.jsp");
                } else {
                    response.sendRedirect("dashboard.jsp");
                }

            } else {

                response.sendRedirect("index.jsp?error=invalid");

            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {

            e.printStackTrace();
            response.sendRedirect("index.jsp?error=server");

        }
    }
}