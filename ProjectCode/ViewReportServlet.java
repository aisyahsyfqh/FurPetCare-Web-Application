package com.lab.controller;

import com.lab.dao.ReportDAO;
import com.lab.model.Report;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;

import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/ViewReportServlet")

public class ViewReportServlet extends HttpServlet {

    private ReportDAO reportDAO;

    @Override
    public void init() {

        reportDAO = new ReportDAO();

    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        // ================= GET ALL REPORTS =================

        List<Report> reportList =
                reportDAO.selectAllReports();

        // ================= SET ATTRIBUTE =================

        request.setAttribute(
                "reportList",
                reportList
        );

        // ================= GET SESSION =================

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
                    "/jsp/lostfound/ReportList_admin.jsp"
            ).forward(request, response);

        }

        // ================= USER PAGE =================

        else {

            request.getRequestDispatcher(
                    "/jsp/lostfound/ReportList.jsp"
            ).forward(request, response);

        }

    }

}