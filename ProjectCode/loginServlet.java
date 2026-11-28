/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java
 */
package com.lab.controller;

import java.io.IOException;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;

import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/LoginServlet")

public class loginServlet extends HttpServlet {

    // ================= DATABASE =================
    private static final String DB_URL
            = "jdbc:mysql://localhost:3306/furpetcare";

    private static final String DB_USER
            = "root";

    private static final String DB_PASSWORD
            = "";

    private static final String DB_DRIVER
            = "com.mysql.cj.jdbc.Driver";

    // ================= LOGIN =================
    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // ================= GET FORM DATA =================
        String username
                = request.getParameter("username");

        String password
                = request.getParameter("password");

        String role
                = request.getParameter("role");

        Connection conn = null;

        PreparedStatement ps = null;

        ResultSet rs = null;

        try {

            Class.forName(DB_DRIVER);

            conn = DriverManager.getConnection(
                    DB_URL,
                    DB_USER,
                    DB_PASSWORD
            );

            // ================= SQL =================
            String sql
                    = "SELECT * FROM users "
                    + "WHERE username=? "
                    + "AND password=? "
                    + "AND role=?";

            ps = conn.prepareStatement(sql);

            ps.setString(1, username);

            ps.setString(2, password);

            ps.setString(3, role);

            rs = ps.executeQuery();

            // ================= LOGIN SUCCESS =================
            if (rs.next()) {

                HttpSession session
                        = request.getSession();

                session.setAttribute(
                        "user",
                        rs.getString("username")
                );

                session.setAttribute(
                        "role",
                        rs.getString("role")
                );

                session.setAttribute(
                        "userId",
                        rs.getInt("id")
                );

                // ================= ADMIN =================
                if ("admin".equalsIgnoreCase(role)) {

                    response.sendRedirect(
                            request.getContextPath()
                            + "/jsp/admin/home_admin.jsp"
                    );

                } // ================= USER =================
                else {

                    response.sendRedirect(
                            request.getContextPath()
                            + "/jsp/home.jsp"
                    );

                }

            } // ================= LOGIN FAILED =================
            else {

                request.setAttribute(
                        "errorMessage",
                        "Invalid username, password or role."
                );

                request.getRequestDispatcher(
                        "/jsp/login.jsp"
                ).forward(request, response);

            }

        } catch (Exception e) {

            e.printStackTrace();

            request.setAttribute(
                    "errorMessage",
                    "Database Error : " + e.getMessage()
            );

            request.getRequestDispatcher(
                    "/jsp/login.jsp"
            ).forward(request, response);

        } finally {

            // ================= CLOSE RESULTSET =================
            try {

                if (rs != null) {

                    rs.close();

                }

            } catch (Exception e) {

            }

            // ================= CLOSE PREPARED STATEMENT =================
            try {

                if (ps != null) {

                    ps.close();

                }

            } catch (Exception e) {

            }

            // ================= CLOSE CONNECTION =================
            try {

                if (conn != null) {

                    conn.close();

                }

            } catch (Exception e) {

            }

        }

    }

}
