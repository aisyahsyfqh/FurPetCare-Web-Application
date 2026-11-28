package com.lab.controller;

import com.lab.dao.AdoptionDAO;
import com.lab.model.Adoption;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/UpdateAdoptionServlet")
public class UpdateAdoptionServlet extends HttpServlet {

    private AdoptionDAO adoptionDAO;

    @Override
    public void init() {

        adoptionDAO = new AdoptionDAO();

    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        Adoption adoption = new Adoption();

        adoption.setAdoptionId(
                Integer.parseInt(
                        request.getParameter(
                                "adoptionId")));

        adoption.setName(
                request.getParameter(
                        "name"));

        adoption.setPetId(
                request.getParameter(
                        "petId"));

        adoption.setEmail(
                request.getParameter(
                        "email"));

        adoption.setContactNumber(
                request.getParameter(
                        "contactNumber"));

        adoption.setAdoptionDate(
                request.getParameter(
                        "adoptionDate"));

        adoption.setStatus(
                request.getParameter(
                        "status"));

        adoptionDAO.updateAdoption(
                adoption);

        response.sendRedirect(
                request.getContextPath()
                + "/ViewAdoptionServlet"
        );
    }
}
