package com.lab.controller;

import com.lab.dao.ReportDAO;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;

import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/DeleteReportServlet")

public class DeleteReportServlet extends HttpServlet {

    private ReportDAO reportDAO;

    @Override
    public void init() {

        reportDAO = new ReportDAO();

    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        // GET ID

        int reportId =
                Integer.parseInt(
                        request.getParameter("id")
                );

        // DELETE DATA

        reportDAO.deleteReport(reportId);

        // REDIRECT BACK

        response.sendRedirect(
                request.getContextPath()
                + "/ViewReportServlet"
        );

    }

}