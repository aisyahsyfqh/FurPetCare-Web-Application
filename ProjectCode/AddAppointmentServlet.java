package com.lab.controller;

import com.lab.dao.AppointmentDAO;
import com.lab.model.Appointment;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/AddAppointmentServlet")
public class AddAppointmentServlet extends HttpServlet {

    private AppointmentDAO appointmentDAO;

    @Override
    public void init() {
        appointmentDAO = new AppointmentDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        Appointment appointment = new Appointment();

        appointment.setOwnerName(
                request.getParameter("ownerName"));

        appointment.setPhoneNumber(
                request.getParameter("phoneNumber"));

        appointment.setPetName(
                request.getParameter("petName"));

        appointment.setPetType(
                request.getParameter("petType"));

        appointment.setAppointmentDate(
                request.getParameter("appointmentDate"));

        appointment.setAppointmentTime(
                request.getParameter("appointmentTime"));

        appointment.setDescription(
                request.getParameter("description"));

        appointment.setStatus("Pending");

        boolean success =
                appointmentDAO.insertAppointment(
                        appointment);

        if(success){

            response.sendRedirect(
                    request.getContextPath()
                    + "/ViewAppointmentServlet");

        } else {

            response.getWriter().println(
                    "Failed to save appointment.");
        }
    }
}