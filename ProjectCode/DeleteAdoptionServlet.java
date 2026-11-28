package com.lab.controller;

import com.lab.dao.AdoptionDAO;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/DeleteAdoptionServlet")
public class DeleteAdoptionServlet extends HttpServlet {

    private AdoptionDAO adoptionDAO;

    @Override
    public void init() {

        adoptionDAO = new AdoptionDAO();

    }

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int adoptionId =
                Integer.parseInt(
                        request.getParameter("id"));

        adoptionDAO.deleteAdoption(
                adoptionId);

        response.sendRedirect(
                request.getContextPath()
                + "/ViewAdoptionServlet");
    }
}