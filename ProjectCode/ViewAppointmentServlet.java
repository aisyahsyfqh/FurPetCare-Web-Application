package com.lab.controller;

import com.lab.dao.AppointmentDAO;
import com.lab.model.Appointment;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;

import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import javax.servlet.http.HttpSession;

@WebServlet("/ViewAppointmentServlet")

public class ViewAppointmentServlet extends HttpServlet {

    private AppointmentDAO appointmentDAO;

    @Override
    public void init() {

        appointmentDAO = new AppointmentDAO();

    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        // =========================================
        // GET LOGIN SESSION
        // =========================================

        HttpSession session =
                request.getSession(false);

        String role = null;

        if (session != null) {

            role = (String)
                    session.getAttribute("role");

        }

        // =========================================
        // GET APPOINTMENT LIST
        // =========================================

        List<Appointment> appointmentList =
                appointmentDAO.selectAllAppointments();

        request.setAttribute(
                "appointmentList",
                appointmentList
        );

        if ("admin".equalsIgnoreCase(role)) {

            request.getRequestDispatcher(
                    "/jsp/veterinary/AppointmentList_admin.jsp"
            ).forward(request, response);

        }

        else {

            request.getRequestDispatcher(
                    "/jsp/veterinary/AppointmentList.jsp"
            ).forward(request, response);

        }

    }

}