<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.lab.model.Adoption" %>

<%
    Adoption adoption = (Adoption) request.getAttribute("adoption");
%>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Admin Dashboard | Edit Adoption</title>

        <!-- Google Font -->
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">

        <!-- CSS -->
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/navbar.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/veterinary.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/footer.css">

        <style>
            .locked-field {
                background-color: #f0f4f8 !important;
                color: #7b8da3 !important;
                cursor: not-allowed;
                border-color: #d1e3f0 !important;
            }
        </style>
    </head>
    <body>

        <%@ include file="../admin/navbar_admin.jsp" %>

        <section class="report-form-section">
            <div class="report-container">

                <h2 class="section-title">Edit Adoption Record</h2>
                <p class="report-text">Review applicant details and update the current application status.</p>

                <% if (adoption != null) { %>

                <!-- PET IMAGE PREVIEW -->
                <div style="text-align: center; margin-bottom: 25px;">
                    <% if (adoption.getPetImage() != null && !adoption.getPetImage().isEmpty()) {%>
                    <img src="<%= request.getContextPath()%>/images/<%= adoption.getPetImage()%>" 
                         alt="Pet Image" 
                         style="width: 150px; height: 150px; object-fit: cover; border-radius: 15px; border: 4px solid #ADD8E6; box-shadow: 0 4px 10px rgba(25,25,112,0.15);">
                    <% } else { %>
                    <div style="width: 150px; height: 150px; margin: 0 auto; background: #f0f8ff; border-radius: 15px; border: 4px solid #ADD8E6; display: flex; align-items: center; justify-content: center; color: #7b8da3;">
                        No Image
                    </div>
                    <% }%>
                    <h3 style="color: #191970; margin-top: 10px; font-weight: 700;"><%= adoption.getPetName() != null ? adoption.getPetName() : "Unknown Pet"%></h3>
                </div>

                <!-- FORM-->
                <form action="<%= request.getContextPath()%>/UpdateAdoptionServlet" method="post" class="report-form">

                    <input type="hidden" name="adoptionId" value="<%= adoption.getAdoptionId()%>">

                    <!-- LOCKED FIELDS -->
                    <div class="form-group">
                        <label>Applicant Name</label>
                        <input type="text" name="name" value="<%= adoption.getName()%>" class="locked-field" readonly>
                    </div>

                    <div class="form-group">
                        <label>Pet ID</label>
                        <input type="text" name="petId" value="<%= adoption.getPetId()%>" class="locked-field" readonly>
                    </div>

                    <div class="form-group">
                        <label>Email Address</label>
                        <input type="email" name="email" value="<%= adoption.getEmail()%>" class="locked-field" readonly>
                    </div>

                    <div class="form-group">
                        <label>Contact Number</label>
                        <input type="text" name="contactNumber" value="<%= adoption.getContactNumber()%>" class="locked-field" readonly>
                    </div>

                    <div class="form-group">
                        <label>Adoption Date</label>
                        <input type="date" name="adoptionDate" value="<%= adoption.getAdoptionDate()%>" class="locked-field" readonly>
                    </div>

                    <!-- EDITABLE STATUS Control -->
                    <div class="form-group">
                        <label>Application Status</label>
                        <select name="status" required>
                            <option value="Pending" <%= "Pending".equals(adoption.getStatus()) ? "selected" : ""%>>Pending</option>
                            <option value="Approved" <%= "Approved".equals(adoption.getStatus()) ? "selected" : ""%>>Approved</option>
                            <option value="Rejected" <%= "Rejected".equals(adoption.getStatus()) ? "selected" : ""%>>Rejected</option>
                        </select>
                    </div>

                    <div class="form-buttons">
                        <button type="submit" class="edit-btn">Save Changes</button>
                        <a href="${pageContext.request.contextPath}/ViewAdoptionServlet" class="delete-btn">Cancel</a>
                    </div>

                </form>

                <% } else { %>
                <p style="text-align:center; color:#d90429; font-weight: 600;">Error: Adoption record not found.</p>
                <% }%>

            </div>
        </section>

        <%@ include file="../admin/footer_admin.jsp" %>

    </body>
</html>