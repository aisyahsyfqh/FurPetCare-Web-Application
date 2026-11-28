package com.lab.controller;

import com.lab.dao.AppointmentDAO;
import com.lab.model.Appointment;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;

import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import javax.servlet.http.HttpSession;

@WebServlet("/EditAppointmentServlet")

public class EditAppointmentServlet extends HttpServlet {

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

        Appointment appointment =
                appointmentDAO.selectAppointmentById(
                        appointmentId
                );

        request.setAttribute(
                "appointment",
                appointment
        );

        // ================= SESSION =================

        HttpSession session =
                request.getSession(false);

        String role = null;

        if (session != null) {

            role =
                    (String) session.getAttribute(
                            "role"
                    );

        }

        // ================= ADMIN =================

        if ("admin".equalsIgnoreCase(role)) {

            request.getRequestDispatcher(
                    "/jsp/veterinary/editAppointment_admin.jsp"
            ).forward(request, response);

        }

        // ================= USER =================

        else {

            request.getRequestDispatcher(
                    "/jsp/veterinary/editAppointment.jsp"
            ).forward(request, response);

        }

    }

}