package com.lab.controller;

import com.lab.dao.PetDAO;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;

import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/DeletePetServlet")

public class DeletePetServlet extends HttpServlet {

    private PetDAO petDAO;

    @Override
    public void init() {

        petDAO = new PetDAO();

    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String petId =
                request.getParameter("id");

        petDAO.deletePet(petId);
        
        response.sendRedirect(
                request.getContextPath()
                + "/jsp/adoption/publishPet.jsp"
        );

    }

}