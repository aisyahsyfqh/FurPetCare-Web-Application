package com.lab.controller;

import com.lab.dao.AppointmentDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/DeleteAppointmentServlet")
public class DeleteAppointmentServlet extends HttpServlet {

    private AppointmentDAO appointmentDAO;

    @Override
    public void init() {

        appointmentDAO = new AppointmentDAO();

    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        int appointmentId =
                Integer.parseInt(
                        request.getParameter("id")
                );

        appointmentDAO.deleteAppointment(
                appointmentId
        );

        response.sendRedirect(
                request.getContextPath()
                + "/ViewAppointmentServlet"
        );
    }
}