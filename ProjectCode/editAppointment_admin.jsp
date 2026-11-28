<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.lab.model.Appointment" %>

<%
    Appointment appointment
            = (Appointment) request.getAttribute(
                    "appointment"
            );
%>

<!DOCTYPE html>
<html lang="en">

    <head>

        <meta charset="UTF-8">

        <meta name="viewport"
              content="width=device-width, initial-scale=1.0">

        <title>
            Admin Dashboard | Edit Appointment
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

            /* ================= LOCKED FIELD ================= */

            .locked-field{

                background-color:#f0f4f8 !important;

                color:#7b8da3 !important;

                cursor:not-allowed;

                border-color:#d1e3f0 !important;
            }

        </style>

    </head>

    <body>

        <%@ include file="../admin/navbar_admin.jsp" %>

        <section class="report-form-section">

            <div class="report-container">

                <!-- TITLE -->

                <h2 class="section-title">

                    Edit Appointment Record

                </h2>

                <p class="report-text">

                    Review appointment details and update consultation status.

                </p>

                <% if (appointment != null) {%>

                <!-- FORM -->

                <form action="${pageContext.request.contextPath}/UpdateAppointmentServlet"
                      method="post"
                      class="report-form">

                    <!-- HIDDEN ID -->

                    <input type="hidden"
                           name="appointmentId"
                           value="<%= appointment.getAppointmentId()%>">

                    <input type="hidden"
                           name="ownerName"
                           value="<%= appointment.getOwnerName()%>">

                    <input type="hidden"
                           name="phoneNumber"
                           value="<%= appointment.getPhoneNumber()%>">

                    <input type="hidden"
                           name="petName"
                           value="<%= appointment.getPetName()%>">

                    <input type="hidden"
                           name="petType"
                           value="<%= appointment.getPetType()%>">

                    <input type="hidden"
                           name="appointmentDate"
                           value="<%= appointment.getAppointmentDate()%>">

                    <input type="hidden"
                           name="appointmentTime"
                           value="<%= appointment.getAppointmentTime()%>">

                    <input type="hidden"
                           name="description"
                           value="<%= appointment.getDescription()%>">

                    <!-- OWNER -->

                    <div class="form-group">

                        <label>

                            Owner Name

                        </label>

                        <input type="text"
                               value="<%= appointment.getOwnerName()%>"
                               class="locked-field"
                               readonly>

                    </div>

                    <!-- PHONE -->

                    <div class="form-group">

                        <label>

                            Phone Number

                        </label>

                        <input type="text"
                               value="<%= appointment.getPhoneNumber()%>"
                               class="locked-field"
                               readonly>

                    </div>

                    <!-- PET -->

                    <div class="form-group">

                        <label>

                            Pet Name

                        </label>

                        <input type="text"
                               value="<%= appointment.getPetName()%>"
                               class="locked-field"
                               readonly>

                    </div>

                    <!-- PET TYPE -->

                    <div class="form-group">

                        <label>

                            Pet Type

                        </label>

                        <input type="text"
                               value="<%= appointment.getPetType()%>"
                               class="locked-field"
                               readonly>

                    </div>

                    <!-- DATE -->

                    <div class="form-group">

                        <label>

                            Appointment Date

                        </label>

                        <input type="text"
                               value="<%= appointment.getAppointmentDate()%>"
                               class="locked-field"
                               readonly>

                    </div>

                    <!-- TIME -->

                    <div class="form-group">

                        <label>

                            Appointment Time

                        </label>

                        <input type="text"
                               value="<%= appointment.getAppointmentTime()%>"
                               class="locked-field"
                               readonly>

                    </div>

                    <!-- DESCRIPTION -->

                    <div class="form-group">

                        <label>

                            Description

                        </label>

                        <textarea rows="5"
                                  class="locked-field"
                                  readonly><%= appointment.getDescription()%></textarea>

                    </div>

                    <!-- STATUS -->

                    <div class="form-group">

                        <label>

                            Appointment Status

                        </label>

                        <select name="status"
                                required>

                            <option value="Pending"
                                    <%= "Pending".equalsIgnoreCase(
                                            appointment.getStatus())
                                            ? "selected"
                                            : ""%>>

                                Pending

                            </option>

                            <option value="Approved"
                                    <%= "Approved".equalsIgnoreCase(
                                            appointment.getStatus())
                                            ? "selected"
                                            : ""%>>

                                Approved

                            </option>

                            <option value="Completed"
                                    <%= "Completed".equalsIgnoreCase(
                                            appointment.getStatus())
                                            ? "selected"
                                            : ""%>>

                                Completed

                            </option>

                            <option value="Cancelled"
                                    <%= "Cancelled".equalsIgnoreCase(
                                            appointment.getStatus())
                                            ? "selected"
                                            : ""%>>

                                Cancelled

                            </option>

                        </select>

                    </div>

                    <!-- BUTTONS -->

                    <div class="form-buttons">

                        <button type="submit"
                                class="edit-btn">

                            Save Changes

                        </button>

                        <a href="${pageContext.request.contextPath}/ViewAppointmentServlet"
                           class="delete-btn">

                            Cancel

                        </a>

                    </div>

                </form>

                <% } else { %>

                <p style="
                   text-align:center;
                   color:#d90429;
                   font-weight:600;
                   ">

                    Error: Appointment record not found.

                </p>

                <% }%>

            </div>

        </section>

        <%@ include file="../admin/footer_admin.jsp" %>

    </body>

</html>