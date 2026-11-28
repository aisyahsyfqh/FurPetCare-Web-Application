<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.lab.model.Appointment" %>

<%
    List<Appointment> appointmentList = (List<Appointment>) request.getAttribute("appointmentList");
    int totalAppointments = 0;
    int pendingAppointments = 0;

    if (appointmentList != null) {
        totalAppointments = appointmentList.size();
        for (Appointment appt : appointmentList) {
            if ("Pending".equalsIgnoreCase(appt.getStatus())) {
                pendingAppointments++;
            }
        }
    }
%>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Admin Dashboard | Manage Veterinary Appointments</title>

        <!-- Google Font -->
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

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
                text-align: center;
                min-width: 85px;
            }
            .badge-pending {
                background: linear-gradient(135deg, #f6c23e, #dda20a);
            }
            .badge-approved {
                background: linear-gradient(135deg, #1cc88a, #13855c);
            }
            .badge-completed {
                background: linear-gradient(135deg, #36b9cc, #258391);
            }
            .badge-cancelled {
                background: linear-gradient(135deg, #e74a3b, #be2617);
            }
        </style>
    </head>
    <body>

        <%@ include file="../admin/navbar_admin.jsp" %>

        <section class="lostfound-hero-section" style="padding: 35px 60px;">
            <div class="lostfound-info">
                <h1 style="font-size:38px;">Clinic Management</h1>
                <h2>Veterinary Appointments</h2>
                <p>Monitor upcoming consultations, update booking statuses, and manage the clinic schedule.</p>
            </div>

            <div class="lostfound-status-wrapper">
                <div class="lostfound-status-box">
                    <div class="lostfound-image-label" style="margin-top: 0; background: linear-gradient(135deg, #8ecae6, #191970);">Total Bookings</div>
                    <div class="lostfound-total-info">
                        <p style="font-size: 36px; color: #191970;"><%= totalAppointments%></p>
                    </div>
                </div>

                <div class="lostfound-status-box">
                    <div class="lostfound-image-label" style="margin-top: 0; background: linear-gradient(135deg, #f6c23e, #dda20a);">Pending Approvals</div>
                    <div class="lostfound-total-info">
                        <p style="font-size: 36px; color: #dda20a;"><%= pendingAppointments%></p>
                    </div>
                </div>
            </div>
        </section>

        <section class="report-table-section">
            <h2 style="text-align:center;">All Consultations</h2>
            <p style="text-align:center;" class="lostfound-report-text">Review booking details and update consultation statuses.</p>

            <div class="table-wrapper">
                <table class="report-table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Owner Details</th>
                            <th>Pet Info</th>
                            <th>Schedule</th>
                            <th>Description</th>
                            <th>Status</th>
                            <th>Admin Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            if (appointmentList != null && !appointmentList.isEmpty()) {
                                for (Appointment appointment : appointmentList) {
                                    String statusClass = "badge-cancelled";
                                    if ("Pending".equalsIgnoreCase(appointment.getStatus()))
                                        statusClass = "badge-pending";
                                    else if ("Approved".equalsIgnoreCase(appointment.getStatus()))
                                        statusClass = "badge-approved";
                                    else if ("Completed".equalsIgnoreCase(appointment.getStatus()))
                                        statusClass = "badge-completed";
                        %>
                        <tr>
                            <td><strong>#<%= appointment.getAppointmentId()%></strong></td>
                            <td>
                                <strong><%= appointment.getOwnerName()%></strong><br>
                                <span style="font-size: 12px; color: #7b8da3;"><%= appointment.getPhoneNumber()%></span>
                            </td>
                            <td>
                                <strong><%= appointment.getPetName()%></strong><br>
                                <span style="font-size: 12px; color: #7b8da3;">Type: <%= appointment.getPetType()%></span>
                            </td>
                            <td>
                                <%= appointment.getAppointmentDate()%><br>
                                <span style="font-size: 12px; font-weight: 600; color: #191970;"><%= appointment.getAppointmentTime()%></span>
                            </td>
                            <td style="max-width: 200px; text-align: left; font-size: 13px;"><%= appointment.getDescription()%></td>
                            <td>
                                <span class="status-badge <%= statusClass%>"><%= appointment.getStatus()%></span>
                            </td>
                            <td>
                                <div class="table-buttons">
                                    <a class="browse-btn" href="<%= request.getContextPath()%>/EditAppointmentServlet?id=<%= appointment.getAppointmentId()%>">
                                        Edit
                                    </a>
                                    <a class="delete-table-btn" href="<%= request.getContextPath()%>/DeleteAppointmentServlet?id=<%= appointment.getAppointmentId()%>" onclick="return confirm('WARNING: Are you sure you want to completely delete this appointment?');">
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
                            <td colspan="7" style="text-align:center; padding:30px; color: #445b73;">
                                No veterinary appointments found in the system.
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