<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@ page import="com.lab.model.Report" %>

<%

    Report report
            = (Report) request.getAttribute("report");

%>

<!DOCTYPE html>
<html lang="en">

    <head>

        <meta charset="UTF-8">

        <meta name="viewport"
              content="width=device-width, initial-scale=1.0">

        <title>Edit Report | FurPetCare</title>

        <!-- GOOGLE FONT -->

        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap"
              rel="stylesheet">

        <!-- BOOTSTRAP -->

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
              rel="stylesheet">

        <!-- CSS -->

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/navbar.css">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/footer.css">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/lostfound.css">

    </head>

    <body>

        <%@ include file="../navbar.jsp" %>

        <section class="lost-form-page">

            <div class="lost-form-container">

                <!-- ==================================================
                LEFT SIDE
                ================================================== -->

                <div class="lost-form-info">

                    <h1>

                        Update Pet Report

                    </h1>

                    <p>

                        Keep your lost or found pet report updated
                        with the latest information.

                    </p>

                    <p>

                        Accurate details and clear pet images help
                        the FurPetCare community identify pets faster.

                    </p>

                    <p>

                        You may also upload a new image if needed.

                    </p>

                    <!-- IMAGE -->

                    <img
                        src="${pageContext.request.contextPath}/images/<%= report.getPetImage()%>"
                        alt="Pet Image">

                </div>

                <!-- ==================================================
                RIGHT SIDE
                ================================================== -->

                <div class="lost-form-box">

                    <h2>

                        Edit Report

                    </h2>

                    <form action="${pageContext.request.contextPath}/UpdateReportServlet"
                          method="post"
                          enctype="multipart/form-data">

                        <!-- ==================================================
                        HIDDEN ID
                        ================================================== -->

                        <input type="hidden"
                               name="reportId"
                               value="<%= report.getReportId()%>">

                        <!-- ==================================================
                        FULL NAME
                        ================================================== -->

                        <label>

                            Full Name

                        </label>

                        <input type="text"
                               name="fullName"
                               value="<%= report.getFullName()%>"
                               required>

                        <!-- ==================================================
                        EMAIL
                        ================================================== -->

                        <label>

                            Email Address

                        </label>

                        <input type="email"
                               name="email"
                               value="<%= report.getEmail()%>"
                               required>

                        <!-- ==================================================
                        STATUS
                        ================================================== -->

                        <label>

                            Status

                        </label>

                        <select name="status"
                                required>

                            <option value="Lost"
                                    <%= "Lost".equals(report.getStatus())
                                            ? "selected"
                                            : ""%>>

                                Lost

                            </option>

                            <option value="Found"
                                    <%= "Found".equals(report.getStatus())
                                            ? "selected"
                                            : ""%>>

                                Found

                            </option>

                        </select>

                        <!-- ==================================================
                        AREA
                        ================================================== -->

                        <label>

                            Area / Location

                        </label>

                        <select name="area"
                                required>

                            <option value="Putrajaya"
                                    <%= "Putrajaya".equals(report.getArea())
                                            ? "selected"
                                            : ""%>>

                                Putrajaya

                            </option>

                            <option value="Kuala Lumpur"
                                    <%= "Kuala Lumpur".equals(report.getArea())
                                            ? "selected"
                                            : ""%>>

                                Kuala Lumpur

                            </option>

                            <option value="Selangor"
                                    <%= "Selangor".equals(report.getArea())
                                            ? "selected"
                                            : ""%>>

                                Selangor

                            </option>

                            <option value="Johor"
                                    <%= "Johor".equals(report.getArea())
                                            ? "selected"
                                            : ""%>>

                                Johor

                            </option>

                            <option value="Penang"
                                    <%= "Penang".equals(report.getArea())
                                            ? "selected"
                                            : ""%>>

                                Penang

                            </option>

                            <option value="Perak"
                                    <%= "Perak".equals(report.getArea())
                                            ? "selected"
                                            : ""%>>

                                Perak

                            </option>

                            <option value="Sabah"
                                    <%= "Sabah".equals(report.getArea())
                                            ? "selected"
                                            : ""%>>

                                Sabah

                            </option>

                            <option value="Sarawak"
                                    <%= "Sarawak".equals(report.getArea())
                                            ? "selected"
                                            : ""%>>

                                Sarawak

                            </option>

                        </select>

                        <!-- ==================================================
                        DESCRIPTION
                        ================================================== -->

                        <label>

                            Description

                        </label>

                        <textarea name="description"
                                  required><%= report.getDescription()%></textarea>

                        <!-- ==================================================
                        IMAGE
                        ================================================== -->

                        <label>

                            Upload New Pet Image

                        </label>

                        <input type="file"
                               name="petImage"
                               accept="image/*">

                        <!-- ==================================================
                        BUTTON
                        ================================================== -->

                        <button type="submit">

                            Update Report

                        </button>

                    </form>

                </div>

            </div>

        </section>

        <%@ include file="../footer.jsp" %>

    </body>

</html>