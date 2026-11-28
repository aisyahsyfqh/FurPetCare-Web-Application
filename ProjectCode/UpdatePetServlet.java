package com.lab.controller;

import com.lab.dao.PetDAO;
import com.lab.model.Pet;

import java.io.File;
import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;

import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

@WebServlet("/UpdatePetServlet")

@MultipartConfig

public class UpdatePetServlet extends HttpServlet {

    private PetDAO petDAO;

    @Override
    public void init() {

        petDAO =
                new PetDAO();

    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String petId =
                request.getParameter("petId");

        String petName =
                request.getParameter("petName");

        String breed =
                request.getParameter("breed");

        String age =
                request.getParameter("age");

        String gender =
                request.getParameter("gender");

        String description =
                request.getParameter("description");

        Pet oldPet =
                petDAO.selectPetById(
                        petId
                );

        String oldImage =
                oldPet.getImage();

        Part filePart =
                request.getPart("image");

        String fileName =
                filePart.getSubmittedFileName();

        if (fileName == null
                || fileName.isEmpty()) {

            fileName =
                    oldImage;

        } else {

            String uploadPath =
                    getServletContext().getRealPath("")
                    + File.separator
                    + "images";

            filePart.write(
                    uploadPath
                    + File.separator
                    + fileName
            );

        }

        Pet pet =
                new Pet();

        pet.setPetId(
                petId
        );

        pet.setPetName(
                petName
        );

        pet.setBreed(
                breed
        );

        pet.setAge(
                age
        );

        pet.setGender(
                gender
        );

        pet.setDescription(
                description
        );

        pet.setImage(
                fileName
        );

        petDAO.updatePet(
                pet
        );

        response.sendRedirect(
                request.getContextPath()
                + "/jsp/adoption/publishPet.jsp"
        );

    }

}