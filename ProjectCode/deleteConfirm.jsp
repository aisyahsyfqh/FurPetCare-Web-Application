<%-- 
    Document   : deleteConfirm
    Created on : 4 May 2026, 12:12:13?am
    Author     : ASUS
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.lab.model.Report" %>

<%
    Report report = (Report) request.getAttribute("report");

    if (report == null) {
%>

<h3 style="text-align:center;">
    Error: Report not found.
</h3>

<%
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
    <head>

        <meta charset="UTF-8">

        <meta name="viewport"
              content="width=device-width, initial-scale=1.0">

        <title>Confirm Delete | FurPetCare</title>

        <!-- GOOGLE FONT -->
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap"
              rel="stylesheet">

        <!-- CSS -->
        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/navbar.css">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/lostfound.css">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/footer.css">

    </head>

    <body>

        <%@ include file="../navbar.jsp" %>

        <!-- ================= DELETE SECTION ================= -->
        <section class="delete-section">

            <div class="delete-container">

                <h2>Confirm Delete</h2>

                <p class="delete-text">
                    Are you sure you want to delete this report?
                </p>

                <!-- REPORT INFO -->
                <div class="delete-info">

                    <div class="info-item">

                        <strong>Name:</strong>

                        <span>
                            <%= report.getFullName()%>
                        </span>

                    </div>

                    <div class="info-item">

                        <strong>Email:</strong>

                        <span>
                            <%= report.getEmail()%>
                        </span>

                    </div>

                    <div class="info-item">

                        <strong>Location:</strong>

                        <span>
                            <%= report.getArea()%>
                        </span>

                    </div>

                    <div class="info-item">

                        <strong>Description:</strong>

                        <span>
                            <%= report.getDescription()%>
                        </span>

                    </div>

                </div>

                <!-- DELETE FORM -->
                <form action="${pageContext.request.contextPath}/DeleteReportServlet"
                      method="post">

                    <input type="hidden"
                           name="reportId"
                           value="<%= report.getReportId()%>">

                    <div class="btn-group">

                        <button type="submit"
                                class="btn-delete">

                            Delete

                        </button>

                        <a href="${pageContext.request.contextPath}/ViewReportServlet"
                           class="btn-cancel">

                            Cancel

                        </a>

                    </div>

                </form>

            </div>

        </section>

        <%@ include file="../footer.jsp" %>

    </body>
</html>
