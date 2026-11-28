package com.lab.controller;

import com.lab.dao.AppointmentDAO;
import com.lab.model.Appointment;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;

import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/UpdateAppointmentServlet")

public class UpdateAppointmentServlet extends HttpServlet {

    private AppointmentDAO appointmentDAO;

    @Override
    public void init() {

        appointmentDAO = new AppointmentDAO();

    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // ================= GET FORM DATA =================
        int appointmentId
                = Integer.parseInt(
                        request.getParameter(
                                "appointmentId"
                        )
                );

        String ownerName
                = request.getParameter(
                        "ownerName"
                );

        String phoneNumber
                = request.getParameter(
                        "phoneNumber"
                );

        String petName
                = request.getParameter(
                        "petName"
                );

        String petType
                = request.getParameter(
                        "petType"
                );

        String appointmentDate
                = request.getParameter(
                        "appointmentDate"
                );

        String appointmentTime
                = request.getParameter(
                        "appointmentTime"
                );

        String description
                = request.getParameter(
                        "description"
                );

        // ================= GET OLD DATA =================
        Appointment oldAppointment
                = appointmentDAO.selectAppointmentById(
                        appointmentId
                );

        // ================= CREATE OBJECT =================
        Appointment appointment
                = new Appointment();

        appointment.setAppointmentId(
                appointmentId
        );

        appointment.setOwnerName(
                ownerName
        );

        appointment.setPhoneNumber(
                phoneNumber
        );

        appointment.setPetName(
                petName
        );

        appointment.setPetType(
                petType
        );

        appointment.setAppointmentDate(
                appointmentDate
        );

        appointment.setAppointmentTime(
                appointmentTime
        );

        appointment.setDescription(
                description
        );

        // ================= STATUS =================
        String status
                = request.getParameter("status");

        if (status == null || status.isEmpty()) {

            status = oldAppointment.getStatus();

        }

        if (status == null || status.isEmpty()) {

            status = "Pending";

        }

        appointment.setStatus(status);

        // ================= UPDATE DATABASE =================
        appointmentDAO.updateAppointment(
                appointment
        );

        // ================= SESSION =================
        String role
                = (String) request.getSession()
                        .getAttribute("role");

        // ================= REDIRECT =================
        if ("admin".equalsIgnoreCase(role)) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/ViewAppointmentServlet"
            );

        } else {

            response.sendRedirect(
                    request.getContextPath()
                    + "/ViewAppointmentServlet"
            );

        }

    }
}
