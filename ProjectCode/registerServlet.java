/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java
 */

package com.lab.controller;

import java.io.IOException;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;

import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/RegisterServlet")

public class registerServlet extends HttpServlet {

    // ================= DATABASE =================

    private static final String DB_URL
            = "jdbc:mysql://localhost:3306/furpetcare";

    private static final String DB_USER
            = "root";

    private static final String DB_PASSWORD
            = "";

    private static final String DB_DRIVER
            = "com.mysql.cj.jdbc.Driver";

    // ================= REGISTER =================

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

        String confirmPassword
                = request.getParameter("confirmPassword");

        String role
                = request.getParameter("role");

        // ================= CHECK PASSWORD =================

        if (password == null
                || !password.equals(confirmPassword)) {

            request.setAttribute(
                    "errorMessage",
                    "Passwords do not match!"
            );

            request.getRequestDispatcher(
                    "/jsp/register.jsp"
            ).forward(request, response);

            return;

        }

        Connection conn = null;

        PreparedStatement ps = null;

        try {

            // ================= LOAD DRIVER =================

            Class.forName(DB_DRIVER);

            // ================= CONNECT DATABASE =================

            conn = DriverManager.getConnection(
                    DB_URL,
                    DB_USER,
                    DB_PASSWORD
            );

            // ================= INSERT USER =================

            String sql
                    = "INSERT INTO users "
                    + "(username, password, role) "
                    + "VALUES (?, ?, ?)";

            ps = conn.prepareStatement(sql);

            ps.setString(1, username);

            ps.setString(2, password);

            ps.setString(3, role);

            int result
                    = ps.executeUpdate();

            // ================= SUCCESS =================

            if (result > 0) {

                request.setAttribute(
                        "successMessage",
                        "Registration successful!"
                );

                request.getRequestDispatcher(
                        "/jsp/login.jsp"
                ).forward(request, response);

            } // ================= FAILED =================
            else {

                request.setAttribute(
                        "errorMessage",
                        "Registration failed."
                );

                request.getRequestDispatcher(
                        "/jsp/register.jsp"
                ).forward(request, response);

            }

        } catch (Exception e) {

            e.printStackTrace();

            request.setAttribute(
                    "errorMessage",
                    "Database Error : " + e.getMessage()
            );

            request.getRequestDispatcher(
                    "/jsp/register.jsp"
            ).forward(request, response);

        } finally {

            // ================= CLOSE STATEMENT =================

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