<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">

    <head>

        <meta charset="UTF-8">

        <meta name="viewport"
              content="width=device-width, initial-scale=1.0">

        <title>Lost & Found Reports | FurPetCare</title>

        <!-- GOOGLE FONT -->

        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap"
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

        <section class="report-table-section">

            <!-- TITLE -->

            <h2 style="text-align:center;">

                Lost & Found Reports

            </h2>

            <!-- DESCRIPTION -->

            <p style="text-align:center;">

                View recently submitted lost pet reports
                from the FurPetCare community.
                <br></br>

            </p>

            <!-- TABLE WRAPPER -->

            <div class="table-wrapper">

                <table class="report-table">

                    <!-- ==================================================
                    TABLE HEADER
                    ================================================== -->

                    <thead>

                        <tr>

                            <th>Pet Image</th>

                            <th>Full Name</th>

                            <th>Email</th>

                            <th>Status</th>

                            <th>Area</th>

                            <th>Description</th>

                            <th>Actions</th>

                        </tr>

                    </thead>

                    <!-- ==================================================
                    TABLE BODY
                    ================================================== -->

                    <tbody>

                        <c:forEach var="report"
                                   items="${reportList}">

                            <tr>

                                <!-- PET IMAGE -->

                                <td>

                                    <img
                                        class="table-pet-image"

                                        src="${pageContext.request.contextPath}/images/${report.petImage}"

                                        alt="Pet Image">

                                </td>

                                <!-- FULL NAME -->

                                <td>

                                    ${report.fullName}

                                </td>

                                <!-- EMAIL -->

                                <td>

                                    ${report.email}

                                </td>

                                <!-- STATUS -->

                                <td>

                                    ${report.status}

                                </td>

                                <!-- AREA -->

                                <td>

                                    ${report.area}

                                </td>

                                <!-- DESCRIPTION -->

                                <td>

                                    ${report.description}

                                </td>

                                <!-- ACTION BUTTONS -->

                                <td>

                                    <div class="table-buttons">

                                        <!-- UPDATE -->

                                        <a class="browse-btn"

                                           href="${pageContext.request.contextPath}/EditReportServlet?id=${report.reportId}">

                                            Update

                                        </a>

                                        <!-- DELETE -->

                                        <a class="delete-table-btn"

                                           href="${pageContext.request.contextPath}/DeleteReportServlet?id=${report.reportId}"

                                           onclick="return confirm('Are you sure you want to delete this report?');">

                                            Delete

                                        </a>

                                    </div>

                                </td>

                            </tr>

                        </c:forEach>

                    </tbody>

                </table>

            </div>

        </section>

        <!-- ==================================================
        FOOTER
        ================================================== -->

        <%@ include file="../footer.jsp" %>

    </body>

</html>