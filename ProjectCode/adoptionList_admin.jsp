<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.lab.model.Adoption" %>

<%
    // Fetched by ViewAdoptionServlet

    List<Adoption> adoptionList
            = (List<Adoption>) request.getAttribute("adoptionList");

    int totalApplications = 0;

    int pendingApplications = 0;

    if (adoptionList != null) {

        totalApplications = adoptionList.size();

        for (Adoption adoption : adoptionList) {

            if ("Pending".equalsIgnoreCase(
                    adoption.getStatus())) {

                pendingApplications++;

            }

        }

    }
%>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Admin Dashboard | Manage Adoptions</title>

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
            .status-pending {
                background: linear-gradient(135deg, #f6c23e, #dda20a);
            }
            .status-approved {
                background: linear-gradient(135deg, #1cc88a, #13855c);
            }
            .status-rejected {
                background: linear-gradient(135deg, #e74a3b, #be2617);
            }
        </style>
    </head>
    <body>

        <%@ include file="../admin/navbar_admin.jsp" %>

        <!-- ==================================================
    HERO SECTION
    ================================================== -->

        <section class="lostfound-hero-section"
                 style="padding:35px 60px;">

            <!-- LEFT -->

            <div class="lostfound-info">

                <h1 style="font-size:38px;">

                    Adoption Management

                </h1>

                <h2>

                    Pet Adoption Applications

                </h2>

                <p>

                    Review adoption requests, manage applicant
                    approvals, and monitor pet adoption activities.

                </p>

            </div>

            <!-- RIGHT -->

            <div class="lostfound-status-wrapper">

                <!-- TOTAL -->

                <div class="lostfound-status-box">

                    <div class="lostfound-image-label"

                         style="
                         margin-top:0;
                         background:
                         linear-gradient(
                         135deg,
                         #8ecae6,
                         #191970
                         );
                         ">

                        Total Applications

                    </div>

                    <div class="lostfound-total-info">

                        <p style="
                           font-size:36px;
                           color:#191970;
                           ">

                            <%= totalApplications%>

                        </p>

                    </div>

                </div>

                <!-- PENDING -->

                <div class="lostfound-status-box">

                    <div class="lostfound-image-label"

                         style="
                         margin-top:0;
                         background:
                         linear-gradient(
                         135deg,
                         #f6c23e,
                         #dda20a
                         );
                         ">

                        Pending Reviews

                    </div>

                    <div class="lostfound-total-info">

                        <p style="
                           font-size:36px;
                           color:#dda20a;
                           ">

                            <%= pendingApplications%>

                        </p>

                    </div>

                </div>

            </div>

        </section>

        <section class="report-table-section">
            <h2 style="text-align:center;">Adoption Applications Management</h2>
            <p class="lostfound-report-text">
                Review applicant details, manage application statuses, or remove invalid requests.
            </p>

            <div class="table-wrapper">
                <table class="report-table">
                    <thead>
                        <tr>
                            <th>Pet Image</th>
                            <th>Pet Info</th>
                            <th>Applicant</th>
                            <th>Contact Details</th>
                            <th>Application Date</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            if (adoptionList != null && !adoptionList.isEmpty()) {
                                for (Adoption adoption : adoptionList) {
                                    // Determine badge color based on status
                                    String statusClass = "status-pending";
                                    if ("Approved".equalsIgnoreCase(adoption.getStatus())) {
                                        statusClass = "status-approved";
                                    } else if ("Rejected".equalsIgnoreCase(adoption.getStatus())) {
                                        statusClass = "status-rejected";
                                    }
                        %>
                        <tr>
                            <td>
                                <% if (adoption.getPetImage() != null && !adoption.getPetImage().isEmpty()) {%>
                                <img src="<%= request.getContextPath()%>/images/<%= adoption.getPetImage()%>" class="table-pet-image" alt="Pet Image">
                                <% } else { %>
                                <div class="table-pet-image" style="display:flex; align-items:center; justify-content:center; background:#f0f8ff; color:#7b8da3; font-size:12px; border: 2px dashed #ADD8E6;">No Image</div>
                                <% }%>
                            </td>
                            <td>
                                <strong><%= adoption.getPetName() != null ? adoption.getPetName() : "Unknown Pet"%></strong><br>
                                <span style="font-size: 12px; color: #7b8da3;">ID: <%= adoption.getPetId()%></span>
                            </td>
                            <td><%= adoption.getName()%></td>
                            <td>
                                <%= adoption.getEmail()%><br>
                                <span style="font-size: 12px; color: #7b8da3;"><%= adoption.getContactNumber()%></span>
                            </td>
                            <td><%= adoption.getAdoptionDate()%></td>
                            <td>
                                <span class="status-badge <%= statusClass%>"><%= adoption.getStatus()%></span>
                            </td>
                            <td>
                                <div class="table-buttons">
                                    <a href="<%= request.getContextPath()%>/EditAdoptionServlet?id=<%= adoption.getAdoptionId()%>" class="browse-btn">
                                        Edit
                                    </a>
                                    <a href="<%= request.getContextPath()%>/DeleteAdoptionServlet?id=<%= adoption.getAdoptionId()%>" class="delete-table-btn" onclick="return confirm('WARNING: Are you sure you want to permanently delete this adoption record?');">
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
                            <td colspan="7" style="text-align:center; padding:30px; color:#445b73;">
                                No adoption applications found in the database.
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