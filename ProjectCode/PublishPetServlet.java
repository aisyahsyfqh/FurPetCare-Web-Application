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

@WebServlet("/PublishPetServlet")

@MultipartConfig

public class PublishPetServlet extends HttpServlet {

    private static final String UPLOAD_DIRECTORY =
            "images";

    private PetDAO petDAO;

    @Override
    public void init() {

        petDAO = new PetDAO();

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

        Part filePart =
                request.getPart("image");

        String fileName =
                extractFileName(filePart);

        String uploadPath =
                getServletContext().getRealPath("")
                + File.separator
                + UPLOAD_DIRECTORY;

        File uploadDir =
                new File(uploadPath);

        if (!uploadDir.exists()) {

            uploadDir.mkdir();

        }

        filePart.write(
                uploadPath
                + File.separator
                + fileName
        );

        Pet pet =
                new Pet();

        pet.setPetId(petId);

        pet.setPetName(petName);

        pet.setBreed(breed);

        pet.setAge(age);

        pet.setGender(gender);

        pet.setDescription(description);

        pet.setImage(fileName);

        boolean result =
                petDAO.insertPet(pet);

        if (result) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/jsp/adoption/publishPet.jsp"
            );

        } else {

            response.getWriter().println(
                    "Failed to publish pet."
            );

        }
    }

    private String extractFileName(Part part) {

        String contentDisp =
                part.getHeader("content-disposition");

        String[] items =
                contentDisp.split(";");

        for (String s : items) {

            if (s.trim().startsWith("filename")) {

                return s.substring(
                        s.indexOf("=") + 2,
                        s.length() - 1
                );

            }

        }

        return "";
    }
}