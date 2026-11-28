package com.lab.controller;

import com.lab.dao.ReportDAO;
import com.lab.model.Report;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;

import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/EditReportServlet")

public class EditReportServlet extends HttpServlet {

    private ReportDAO reportDAO;

    @Override
    public void init() {

        reportDAO = new ReportDAO();

    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        int reportId =
                Integer.parseInt(
                        request.getParameter("id")
                );

        Report report =
                reportDAO.selectReportById(
                        reportId
                );

        request.setAttribute(
                "report",
                report
        );

        // ================= SESSION =================

        HttpSession session =
                request.getSession(false);

        String role = null;

        if (session != null) {

            role =
                    (String) session.getAttribute(
                            "role"
                    );
        }

        // ================= ADMIN PAGE =================

        if ("admin".equalsIgnoreCase(role)) {

            request.getRequestDispatcher(
                    "/jsp/lostfound/editReport_admin.jsp"
            ).forward(request, response);

        }

        // ================= USER PAGE =================

        else {

            request.getRequestDispatcher(
                    "/jsp/lostfound/editReport.jsp"
            ).forward(request, response);

        }

    }

}