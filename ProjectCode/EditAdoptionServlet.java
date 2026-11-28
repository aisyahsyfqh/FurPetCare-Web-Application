package com.lab.controller;

import com.lab.dao.AdoptionDAO;
import com.lab.model.Adoption;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "EditAdoptionServlet", urlPatterns = {"/EditAdoptionServlet"})
public class EditAdoptionServlet extends HttpServlet {

    private AdoptionDAO adoptionDAO;

    @Override
    public void init() {
        adoptionDAO = new AdoptionDAO();
    }

    // LOAD DATA INTO EDIT PAGE
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int adoptionId = Integer.parseInt(request.getParameter("id"));

        Adoption adoption = adoptionDAO.selectAdoptionById(adoptionId);

        request.setAttribute("adoption", adoption);

        String role = (String) request.getSession()
                .getAttribute("role");

        if ("admin".equalsIgnoreCase(role)) {

            request.getRequestDispatcher(
                    "/jsp/adoption/editAdoption_admin.jsp")
                    .forward(request, response);

        } else {

            request.getRequestDispatcher(
                    "/jsp/adoption/editAdoption.jsp")
                    .forward(request, response);

        }
    }

    // UPDATE DATA INTO DATABASE
    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int adoptionId
                = Integer.parseInt(
                        request.getParameter("adoptionId")
                );

        String name
                = request.getParameter("name");

        String petId
                = request.getParameter("petId");

        String email
                = request.getParameter("email");

        String contactNumber
                = request.getParameter("contactNumber");

        String adoptionDate
                = request.getParameter("adoptionDate");

        Adoption oldAdoption
                = adoptionDAO.selectAdoptionById(
                        adoptionId
                );

        Adoption adoption
                = new Adoption();

        adoption.setAdoptionId(
                adoptionId
        );

        adoption.setName(
                name
        );

        adoption.setPetId(
                petId
        );

        adoption.setEmail(
                email
        );

        adoption.setContactNumber(
                contactNumber
        );

        adoption.setAdoptionDate(
                adoptionDate
        );

        adoption.setStatus(
                oldAdoption.getStatus()
        );

        adoptionDAO.updateAdoption(
                adoption
        );

        response.sendRedirect(
                request.getContextPath()
                + "/ViewAdoptionServlet"
        );
    }
}
