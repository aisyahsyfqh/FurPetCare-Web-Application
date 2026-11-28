package com.lab.controller;

import com.lab.dao.AdoptionDAO;
import com.lab.model.Adoption;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ViewAdoptionServlet")
public class ViewAdoptionServlet extends HttpServlet {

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

        List<Adoption> adoptionList =
                adoptionDAO.selectAllAdoptions();

        System.out.println(
                "Total adoption records: "
                + adoptionList.size());

        request.setAttribute(
                "adoptionList",
                adoptionList);

        String role = (String) request.getSession()
                              .getAttribute("role");

        if ("admin".equalsIgnoreCase(role)) {

            request.getRequestDispatcher(
                    "/jsp/adoption/adoptionList_admin.jsp")
                    .forward(request, response);

        } else {

            request.getRequestDispatcher(
                    "/jsp/adoption/adoptionList.jsp")
                    .forward(request, response);

        }
    }
}