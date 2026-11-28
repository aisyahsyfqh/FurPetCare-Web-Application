<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.lab.model.Report" %>

<%
    Report report
            = (Report) request.getAttribute(
                    "report"
            );
%>

<!DOCTYPE html>
<html lang="en">

    <head>

        <meta charset="UTF-8">

        <meta name="viewport"
              content="width=device-width, initial-scale=1.0">

        <title>
            Admin Dashboard | Edit Report
        </title>

        <!-- GOOGLE FONT -->

        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap"
              rel="stylesheet">

        <!-- CSS -->

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/navbar.css">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/veterinary.css">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/footer.css">

        <style>

            .locked-field{

                background-color:#f0f4f8 !important;

                color:#7b8da3 !important;

                cursor:not-allowed;

                border-color:#d1e3f0 !important;
            }

            .preview-image{

                width:160px;

                height:160px;

                object-fit:cover;

                border-radius:18px;

                border:4px solid #ADD8E6;

                box-shadow:
                    0 4px 12px rgba(25,25,112,0.15);
            }

        </style>

    </head>

    <body>

        <%@ include file="../admin/navbar_admin.jsp" %>

        <section class="report-form-section">

            <div class="report-container">

                <h2 class="section-title">

                    Edit Lost & Found Report

                </h2>

                <p class="report-text">

                    Review report details and update report status.

                </p>

                <% if (report != null) {%>

                <!-- IMAGE -->

                <div style="text-align:center;
                     margin-bottom:25px;">

                    <img src="${pageContext.request.contextPath}/images/<%= report.getPetImage()%>"
                         class="preview-image"
                         alt="Pet Image">

                </div>

                <!-- FORM -->

                <form action="${pageContext.request.contextPath}/UpdateReportServlet"
                      method="post"
                      enctype="multipart/form-data"
                      class="report-form">

                    <!-- ID -->

                    <input type="hidden"
                           name="reportId"
                           value="<%= report.getReportId()%>">

                    <!-- FULL NAME -->

                    <div class="form-group">

                        <label>

                            Full Name

                        </label>

                        <input type="text"
                               name="fullName"
                               value="<%= report.getFullName()%>"
                               class="locked-field"
                               readonly>

                    </div>

                    <!-- EMAIL -->

                    <div class="form-group">

                        <label>

                            Email Address

                        </label>

                        <input type="text"
                               name="area"
                               value="<%= report.getArea()%>"
                               class="locked-field"
                               readonly>

                    </div>

                    <!-- AREA -->

                    <div class="form-group">

                        <label>

                            Area

                        </label>

                        <input type="text"
                               name="area"
                               value="<%= report.getArea()%>"
                               class="locked-field"
                               readonly>

                    </div>

                    <!-- DESCRIPTION -->

                    <div class="form-group">

                        <label>

                            Description

                        </label>

                        <textarea name="description"
                                  rows="5"
                                  class="locked-field"
                                  readonly><%= report.getDescription()%></textarea>

                    </div>

                    <!-- STATUS -->

                    <div class="form-group">

                        <label>

                            Report Status

                        </label>

                        <select name="status"
                                required>

                            <option value="Lost"
                                    <%= "Lost".equalsIgnoreCase(
                                            report.getStatus())
                                            ? "selected"
                                            : ""%>>

                                Lost

                            </option>

                            <option value="Found"
                                    <%= "Found".equalsIgnoreCase(
                                            report.getStatus())
                                            ? "selected"
                                            : ""%>>

                                Found

                            </option>

                        </select>

                    </div>

                    <!-- IMAGE UPDATE -->

                    <div class="form-group">

                        <label>

                            Upload New Pet Image

                        </label>

                        <input type="file"
                               name="petImage"
                               accept="image/*">

                    </div>

                    <!-- BUTTONS -->

                    <div class="form-buttons">

                        <button type="submit"
                                class="edit-btn">

                            Save Changes

                        </button>

                        <a href="${pageContext.request.contextPath}/ViewReportServlet"
                           class="delete-btn">

                            Cancel

                        </a>

                    </div>

                </form>

                <% } else { %>

                <p style="
                   text-align:center;
                   color:red;
                   font-weight:600;
                   ">

                    Report not found.

                </p>

                <% }%>

            </div>

        </section>

        <%@ include file="../admin/footer_admin.jsp" %>

    </body>

</html>