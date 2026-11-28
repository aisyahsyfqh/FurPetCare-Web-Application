<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.lab.model.Report" %>

<%
    List<Report> reportList = (List<Report>) request.getAttribute("reportList");
    int totalLost = 0;
    int totalFound = 0;

    if (reportList != null) {
        for (Report r : reportList) {
            if ("Lost".equalsIgnoreCase(r.getStatus())) {
                totalLost++;
            } else if ("Found".equalsIgnoreCase(r.getStatus())) {
                totalFound++;
            }
        }
    }
%>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Admin Dashboard | Manage Lost & Found</title>

        <!-- Google Font -->
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">

        <!-- CSS -->
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/navbar.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/lostfound.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/footer.css">

        <style>
            .status-badge {
                padding: 6px 14px;
                border-radius: 20px;
                font-size: 12px;
                font-weight: 600;
                color: white;
                display: inline-block;
            }
            .badge-lost {
                background: linear-gradient(135deg, #ff758f, #d90429);
            }
            .badge-found {
                background: linear-gradient(135deg, #1cc88a, #13855c);
            }
        </style>
    </head>
    <body>

        <%@ include file="../admin/navbar_admin.jsp" %>

        <section class="lostfound-hero-section" style="padding: 35px 60px;">
            <div class="lostfound-info">
                <h1 style="font-size:38px;">Report Moderation</h1>
                <h2>Lost & Found Dashboard</h2>
                <p>Monitor community submissions and moderate inaccurate or resolved reports.</p>
            </div>

            <div class="lostfound-status-wrapper">
                <div class="lostfound-status-box">
                    <div class="lostfound-image-label" style="margin-top: 0; background: linear-gradient(135deg, #ff758f, #d90429);">Total Missing Pets</div>
                    <div class="lostfound-total-info">
                        <p style="font-size: 36px; color: #d90429;"><%= totalLost%></p>
                    </div>
                </div>

                <div class="lostfound-status-box">
                    <div class="lostfound-image-label" style="margin-top: 0; background: linear-gradient(135deg, #1cc88a, #13855c);">Total Found Pets</div>
                    <div class="lostfound-total-info">
                        <p style="font-size: 36px; color: #13855c;"><%= totalFound%></p>
                    </div>
                </div>
            </div>
        </section>

        <section class="report-table-section">
            <h2 style="text-align:center;">All Community Reports</h2>
            <p style="text-align:center;" class="lostfound-report-text">Manage submissions dynamically. Delete fake reports or update details.</p>

            <div class="table-wrapper">
                <table class="report-table">
                    <thead>
                        <tr>
                            <th>Pet Image</th>
                            <th>Reporter Info</th>
                            <th>Status</th>
                            <th>Location Area</th>
                            <th>Description</th>
                            <th>Admin Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            if (reportList != null && !reportList.isEmpty()) {
                                for (Report report : reportList) {
                                    String statusClass = "Lost".equalsIgnoreCase(report.getStatus()) ? "badge-lost" : "badge-found";
                        %>
                        <tr>
                            <td>
                                <img class="table-pet-image" src="<%= request.getContextPath()%>/images/<%= report.getPetImage()%>" alt="Pet Image">
                            </td>
                            <td>
                                <strong><%= report.getFullName()%></strong><br>
                                <span style="font-size: 12px; color: #7b8da3;"><%= report.getEmail()%></span>
                            </td>
                            <td>
                                <span class="status-badge <%= statusClass%>"><%= report.getStatus()%></span>
                            </td>
                            <td><%= report.getArea()%></td>
                            <td style="max-width: 250px; text-align: left; font-size: 13px;"><%= report.getDescription()%></td>
                            <td>
                                <div class="table-buttons">
                                    <a class="browse-btn" href="<%= request.getContextPath()%>/EditReportServlet?id=<%= report.getReportId()%>">
                                        Edit
                                    </a>
                                    <a class="delete-table-btn" href="<%= request.getContextPath()%>/DeleteReportServlet?id=<%= report.getReportId()%>" onclick="return confirm('WARNING: Are you sure you want to completely remove this report from the database?');">
                                        Delete
                                    </a>
                                </div>
                            </td>
                        </tr>
                        <%
                            }
                        } else {
                        %>
                        <tr>
                            <td colspan="6" style="text-align:center; padding:30px;">
                                No reports found in the system.
                            </td>
                        </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
            </div>
        </section>

        <%@ include file="../admin/footer_admin.jsp" %>

    </body>
</html>