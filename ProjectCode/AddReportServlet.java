package com.lab.controller;

import com.lab.dao.ReportDAO;
import com.lab.model.Report;

import java.io.File;
import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;

import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

@WebServlet("/AddReportServlet")

@MultipartConfig(
        fileSizeThreshold = 1024 * 1024 * 2,
        maxFileSize = 1024 * 1024 * 10,
        maxRequestSize = 1024 * 1024 * 50
)

public class AddReportServlet extends HttpServlet {

    private static final String UPLOAD_DIRECTORY = "uploads";

    private ReportDAO reportDAO;

    @Override
    public void init() {

        reportDAO = new ReportDAO();

    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        /* ================= GET FORM DATA ================= */
        String fullName
                = request.getParameter("fullName");

        String email
                = request.getParameter("email");

        String status
                = request.getParameter("status");

        String area
                = request.getParameter("area");

        String description
                = request.getParameter("description");

        /* ================= IMAGE ================= */
        Part filePart
                = request.getPart("petImage");

        String fileName
                = extractFileName(filePart);

        /* ================= UPLOAD PATH ================= */
        String uploadPath
                = getServletContext().getRealPath("")
                + File.separator
                + UPLOAD_DIRECTORY;

        File uploadDir
                = new File(uploadPath);

        if (!uploadDir.exists()) {

            uploadDir.mkdir();

        }

        /* ================= SAVE IMAGE ================= */
        filePart.write(
                uploadPath
                + File.separator
                + fileName
        );

        /* ================= CREATE OBJECT ================= */
        Report report = new Report();

        report.setFullName(fullName);
        report.setEmail(email);
        report.setStatus(status);
        report.setArea(area);
        report.setDescription(description);
        report.setPetImage(fileName);

        /* ================= INSERT DATABASE ================= */
        boolean result
                = reportDAO.insertReport(report);

        /* ================= REDIRECT ================= */
        if (result) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/ViewReportServlet"
            );

        } else {

            response.sendRedirect(
                    request.getContextPath()
                    + "/jsp/lostfound/lostfound.jsp"
            );
        }

    }

    /* ================= GET FILE NAME ================= */
    private String extractFileName(Part part) {

        String contentDisp
                = part.getHeader("content-disposition");

        String[] items
                = contentDisp.split(";");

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
