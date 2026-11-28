<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">

    <head>

        <meta charset="UTF-8">

        <meta name="viewport"
              content="width=device-width, initial-scale=1.0">

        <title>Veterinary Appointments | FurPetCare</title>

        <link rel="preconnect"
              href="https://fonts.googleapis.com">

        <link rel="preconnect"
              href="https://fonts.gstatic.com"
              crossorigin>

        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
              rel="stylesheet">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/navbar.css">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/footer.css">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/veterinary.css">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/lostfound.css">

    </head>

    <body>

        <%@ include file="../navbar.jsp" %>

        <section class="report-table-section">

            <div class="container">

                <!-- TITLE -->

                <h2 style="text-align:center;">

                    Veterinary Appointments
                </h2>

                <p class="report-text">
                    Manage and monitor your veterinary consultation bookings.
                </p>

                <div class="table-wrapper">

                    <table class="report-table">

                        <thead>

                            <tr>

                                <th>ID</th>

                                <th>Owner</th>

                                <th>Phone</th>

                                <th>Pet Name</th>

                                <th>Pet Type</th>

                                <th>Date</th>

                                <th>Time</th>

                                <th>Description</th>

                                <th>Status</th>

                                <th>Actions</th>

                            </tr>

                        </thead>

                        <tbody>

                            <c:choose>

                                <c:when test="${not empty appointmentList}">

                                    <c:forEach var="appointment"
                                               items="${appointmentList}">

                                        <tr>

                                            <td>
                                                ${appointment.appointmentId}
                                            </td>

                                            <td>
                                                ${appointment.ownerName}
                                            </td>

                                            <td>
                                                ${appointment.phoneNumber}
                                            </td>

                                            <td>
                                                ${appointment.petName}
                                            </td>

                                            <td>
                                                ${appointment.petType}
                                            </td>

                                            <td>
                                                ${appointment.appointmentDate}
                                            </td>

                                            <td>
                                                ${appointment.appointmentTime}
                                            </td>

                                            <td>
                                                ${appointment.description}
                                            </td>

                                            <td>

                                                <span class="status-badge">

                                                    ${appointment.status}

                                                </span>

                                            </td>

                                            <td>

                                                <a href="${pageContext.request.contextPath}/EditAppointmentServlet?id=${appointment.appointmentId}"
                                                   class="edit-btn">

                                                    Update

                                                </a>

                                                <a href="${pageContext.request.contextPath}/DeleteAppointmentServlet?id=${appointment.appointmentId}"
                                                   class="delete-btn"
                                                   onclick="return confirm('Are you sure you want to delete this appointment?');">

                                                    Delete

                                                </a>

                                            </td>

                                        </tr>

                                    </c:forEach>

                                </c:when>

                                <c:otherwise>

                                    <tr>

                                        <td colspan="9"
                                            style="text-align:center; padding:30px;">

                                            No appointments found.

                                        </td>

                                    </tr>

                                </c:otherwise>

                            </c:choose>

                        </tbody>

                    </table>

                </div>

                <div style="text-align:center; margin-top:25px;">

                    <a href="${pageContext.request.contextPath}/jsp/veterinary/veterinary.jsp"
                       class="edit-btn">

                        Book New Appointment

                    </a>

                </div>

            </div>

        </section>

        <%@ include file="../footer.jsp" %>

    </body>

</html>