
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.lab.dao.*" %>
<%@ page import="com.lab.model.*" %>
<%@ page import="java.util.List" %>

<%
    // Fetch live system metrics using the provided DAOs
    AdoptionDAO adoptionDAO = new AdoptionDAO();
    AppointmentDAO appointmentDAO = new AppointmentDAO();
    ReportDAO reportDAO = new ReportDAO();

    int pendingAdoptions = 0;
    List<Adoption> adoptions = adoptionDAO.selectAllAdoptions();
    if (adoptions != null) {
        for (Adoption a : adoptions) {
            if ("Pending".equalsIgnoreCase(a.getStatus())) {
                pendingAdoptions++;
            }
        }
    }

    int pendingAppointments = 0;
    List<Appointment> appointments = appointmentDAO.selectAllAppointments();
    if (appointments != null) {
        for (Appointment appt : appointments) {
            if ("Pending".equalsIgnoreCase(appt.getStatus())) {
                pendingAppointments++;
            }
        }
    }

    int activeReports = 0;
    List<Report> reports = reportDAO.selectAllReports();
    if (reports != null) {
        activeReports = reports.size();
    }
%>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Admin Dashboard | FurPetCare</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">

        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/navbar.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/home.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/footer.css">
    </head>

    <body>

        <%@ include file="navbar_admin.jsp" %>

        <section class="impact-section">
            <div class="impact-container">

                <div class="impact-left">
                    <h2>Welcome, Administrator</h2>
                    <p>
                        Here is your live system overview. Monitor incoming adoption requests, 
                        pending veterinary consultations, and active community reports from the FurPetCare network.
                    </p>

                    <div class="impact-stats">
                        <div class="stat-card" style="width: 180px; padding: 25px 15px;">
                            <h3><%= pendingAdoptions%></h3>
                            <p style="font-weight: 600;">Pending<br>Adoptions</p>
                        </div>

                        <div class="stat-card" style="width: 180px; padding: 25px 15px;">
                            <h3><%= pendingAppointments%></h3>
                            <p style="font-weight: 600;">Pending<br>Appointments</p>
                        </div>

                        <div class="stat-card" style="width: 180px; padding: 25px 15px;">
                            <h3><%= activeReports%></h3>
                            <p style="font-weight: 600;">Total Active<br>Reports</p>
                        </div>
                    </div>
                </div>

                <div class="impact-right">
                    <img src="${pageContext.request.contextPath}/images/home.jpeg" alt="Admin Dashboard Overview">
                </div>

            </div>
        </section>

        <section class="featured">
            <h2>Quick Management Actions</h2>

            <div class="featured-container">

                <div class="animal-card">
                    <div class="animal-image" style="height: 180px; overflow: hidden; border-radius: 15px;">
                        <img src="${pageContext.request.contextPath}/images/adopt.png" alt="Manage Adoptions" style="width: 100%; height: 100%; object-fit: cover;">
                    </div>
                    <h3>Adoption Module</h3>
                    <p>Review and process pending pet adoption applications.</p>
                    <a href="${pageContext.request.contextPath}/ViewAdoptionServlet">
                        <button class="adopt-btn">Manage Adoptions</button>
                    </a>
                </div>

                <div class="animal-card">
                    <div class="animal-image" style="height: 180px; overflow: hidden; border-radius: 15px;">
                        <img src="${pageContext.request.contextPath}/images/vet.jpg" alt="Manage Appointments" style="width: 100%; height: 100%; object-fit: cover;">
                    </div>
                    <h3>Veterinary Module</h3>
                    <p>Oversee clinic bookings and user consultation schedules.</p>
                    <a href="${pageContext.request.contextPath}/ViewAppointmentServlet">
                        <button class="adopt-btn">Manage Appointments</button>
                    </a>
                </div>

                <div class="animal-card">
                    <div class="animal-image" style="height: 180px; overflow: hidden; border-radius: 15px;">
                        <img src="${pageContext.request.contextPath}/images/lost1.jpg" alt="Manage Reports" style="width: 100%; height: 100%; object-fit: cover;">
                    </div>
                    <h3>Lost & Found Module</h3>
                    <p>Moderate community reports for missing and found pets.</p>
                    <a href="${pageContext.request.contextPath}/ViewReportServlet">
                        <button class="adopt-btn">Manage Reports</button>
                    </a>
                </div>

            </div>
        </section>

        <%@ include file="footer_admin.jsp" %>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

    </body>
</html>