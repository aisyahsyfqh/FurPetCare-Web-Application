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

@WebServlet("/UpdateReportServlet")

@MultipartConfig(
        fileSizeThreshold = 1024 * 1024 * 2,
        maxFileSize = 1024 * 1024 * 10,
        maxRequestSize = 1024 * 1024 * 50
)

public class UpdateReportServlet extends HttpServlet {

    private static final String UPLOAD_DIRECTORY
            = "uploads";

    private ReportDAO reportDAO;

    @Override
    public void init() {

        reportDAO = new ReportDAO();

    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // ================= GET FORM DATA =================
        int reportId
                = Integer.parseInt(
                        request.getParameter("reportId")
                );

        // ================= GET OLD REPORT =================
        Report existingReport
                = reportDAO.selectReportById(reportId);

        String fullName
                = request.getParameter("fullName");

        if (fullName == null || fullName.isEmpty()) {

            fullName = existingReport.getFullName();

        }

        String email
                = request.getParameter("email");

        if (email == null || email.isEmpty()) {

            email = existingReport.getEmail();

        }

        String area
                = request.getParameter("area");

        if (area == null || area.isEmpty()) {

            area = existingReport.getArea();

        }

        String description
                = request.getParameter("description");

        if (description == null || description.isEmpty()) {

            description = existingReport.getDescription();

        }
        String status
                = request.getParameter("status");

        String oldImage
                = existingReport.getPetImage();

        // ================= HANDLE IMAGE =================
        Part filePart
                = request.getPart("petImage");

        String fileName
                = extractFileName(filePart);

        if (fileName == null
                || fileName.isEmpty()) {

            fileName = oldImage;

        } else {

            // ================= UPLOAD IMAGE =================
            String uploadPath
                    = getServletContext().getRealPath("")
                    + File.separator
                    + UPLOAD_DIRECTORY;

            File uploadDir
                    = new File(uploadPath);

            if (!uploadDir.exists()) {

                uploadDir.mkdir();

            }

            // save image
            filePart.write(
                    uploadPath
                    + File.separator
                    + fileName
            );

        }

        // ================= CREATE REPORT OBJECT =================
        Report report
                = new Report();

        report.setReportId(reportId);

        report.setFullName(fullName);

        report.setEmail(email);

        report.setStatus(status);

        report.setArea(area);

        report.setDescription(description);

        report.setPetImage(fileName);

        // ================= UPDATE DATABASE =================
        boolean result
                = reportDAO.updateReport(report);

        // ================= REDIRECT =================
        if (result) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/ViewReportServlet"
            );

        } else {

            response.sendRedirect(
                    request.getContextPath()
                    + "/jsp/lostfound/editReport.jsp"
            );

        }

    }

    // ================= EXTRACT FILE NAME =================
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
