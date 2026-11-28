package com.lab.controller;

import com.lab.dao.PetDAO;
import com.lab.model.Pet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;

import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/EditPetServlet")

public class EditPetServlet extends HttpServlet {

    private PetDAO petDAO;

    @Override
    public void init() {

        petDAO =
                new PetDAO();

    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String petId =
                request.getParameter("id");

        Pet pet =
                petDAO.selectPetById(
                        petId
                );

        request.setAttribute(
                "pet",
                pet
        );

        request.getRequestDispatcher(
                "/jsp/adoption/editPet.jsp"
        ).forward(request, response);

    }

}