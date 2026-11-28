<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.lab.model.Appointment" %>

<%
    Appointment appointment
            = (Appointment) request.getAttribute("appointment");
%>

<!DOCTYPE html>
<html lang="en">

    <head>

        <meta charset="UTF-8">

        <meta name="viewport"
              content="width=device-width, initial-scale=1.0">

        <title>Edit Appointment | FurPetCare</title>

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

    </head>

    <body>

        <%@ include file="../navbar.jsp" %>

        <section class="report-form-section">

            <div class="report-container">

                <h2 class="section-title">
                    Edit Appointment
                </h2>

                <p class="report-text">
                    Update veterinary consultation booking details.
                </p>

                <form action="${pageContext.request.contextPath}/UpdateAppointmentServlet"
                      method="post"
                      class="report-form">

                    <input type="hidden"
                           name="appointmentId"
                           value="<%= appointment.getAppointmentId()%>">

                    <div class="form-group">

                        <label>
                            Owner Name
                        </label>

                        <input type="text"
                               name="ownerName"
                               value="<%= appointment.getOwnerName()%>"
                               required>

                    </div>

                    <div class="form-group">

                        <label>
                            Phone Number
                        </label>

                        <input type="text"
                               name="phoneNumber"
                               value="<%= appointment.getPhoneNumber()%>"
                               required>

                    </div>

                    <div class="form-group">

                        <label>
                            Pet Name
                        </label>

                        <input type="text"
                               name="petName"
                               value="<%= appointment.getPetName()%>"
                               required>

                    </div>

                    <div class="form-group">

                        <label>
                            Pet Type
                        </label>

                        <select name="petType"
                                required>

                            <option value="Dog"
                                    <%= "Dog".equals(appointment.getPetType()) ? "selected" : ""%>>
                                Dog
                            </option>

                            <option value="Cat"
                                    <%= "Cat".equals(appointment.getPetType()) ? "selected" : ""%>>
                                Cat
                            </option>

                            <option value="Rabbit"
                                    <%= "Rabbit".equals(appointment.getPetType()) ? "selected" : ""%>>
                                Rabbit
                            </option>

                            <option value="Bird"
                                    <%= "Bird".equals(appointment.getPetType()) ? "selected" : ""%>>
                                Bird
                            </option>

                            <option value="Others"
                                    <%= "Others".equals(appointment.getPetType()) ? "selected" : ""%>>
                                Others
                            </option>

                        </select>

                    </div>

                    <div class="form-group">

                        <label>
                            Appointment Date
                        </label>

                        <input type="date"
                               name="appointmentDate"
                               value="<%= appointment.getAppointmentDate()%>"
                               required>

                    </div>

                    <div class="form-group">

                        <label>
                            Appointment Time
                        </label>

                        <input type="time"
                               name="appointmentTime"
                               value="<%= appointment.getAppointmentTime()%>"
                               required>

                    </div>

                    <div class="form-group">

                        <label>
                            Description
                        </label>

                        <textarea name="description"
                                  rows="5"
                                  required><%= appointment.getDescription()%></textarea>

                    </div>

                    <div class="form-group">

                        <label>
                            Appointment Status
                        </label>

                        <input type="text"
                               value="<%= appointment.getStatus()%>"
                               readonly>

                    </div>


                    <div class="form-buttons">

                        <button type="submit"
                                class="edit-btn">

                            Update Appointment

                        </button>

                        <a href="${pageContext.request.contextPath}/ViewAppointmentServlet"
                           class="delete-btn">

                            Cancel

                        </a>

                    </div>

                </form>

            </div>

        </section>

        <%@ include file="../footer.jsp" %>

    </body>

</html>