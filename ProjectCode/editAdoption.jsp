<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.lab.model.Adoption"%>

<%
    Adoption adoption
            = (Adoption) request.getAttribute("adoption");
%>

<!DOCTYPE html>
<html>
    <head>

        <title>Edit Adoption</title>

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/navbar.css">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/adoption.css">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/footer.css">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/veterinary.css">

        <style>

            .edit-container {
                width: 60%;
                margin: 40px auto;
                padding: 20px;
                background: #fff;
                border-radius: 10px;
                box-shadow: 0 0 10px rgba(0,0,0,0.1);
            }

            .form-group {
                margin-bottom: 15px;
            }

            .form-group label {
                display: block;
                font-weight: bold;
                margin-bottom: 5px;
            }

            .form-group input,
            .form-group select {
                width: 100%;
                padding: 8px;
            }

            .pet-preview {
                text-align: center;
                margin-bottom: 20px;
            }

            .pet-preview img {
                width: 150px;
                height: 150px;
                object-fit: cover;
                border-radius: 10px;
            }


        </style>

    </head>

    <body>

        <%@ include file="../navbar.jsp" %>

        <div class="edit-container">

            <h2 style="text-align:center;">Edit Adoption</h2>

            <% if (adoption != null) { %>

            <!-- PET IMAGE -->
            <div class="pet-preview">

                <%
                    if (adoption.getPetImage() != null && !adoption.getPetImage().isEmpty()) {
                %>

                <img src="<%= request.getContextPath()%>/images/<%= adoption.getPetImage()%>"
                     alt="Pet Image">

                <% } else { %>

                <p>No image available</p>

                <% }%>

                <h3><%= adoption.getPetName()%></h3>

            </div>

            <!-- FORM -->
            <form action="<%= request.getContextPath()%>/EditAdoptionServlet"
                  method="post">

                <!-- hidden ID -->
                <input type="hidden" name="adoptionId"
                       value="<%= adoption.getAdoptionId()%>">

                <div class="form-group">
                    <label>Name</label>
                    <input type="text" name="name"
                           value="<%= adoption.getName()%>" required>
                </div>

                <div class="form-group">
                    <label>Pet ID</label>
                    <input type="text" name="petId"
                           value="<%= adoption.getPetId()%>" required>
                </div>

                <div class="form-group">
                    <label>Email</label>
                    <input type="email" name="email"
                           value="<%= adoption.getEmail()%>" required>
                </div>

                <div class="form-group">
                    <label>Contact Number</label>
                    <input type="text" name="contactNumber"
                           value="<%= adoption.getContactNumber()%>" required>
                </div>

                <div class="form-group">
                    <label>Adoption Date</label>
                    <input type="date" name="adoptionDate"
                           value="<%= adoption.getAdoptionDate()%>" required>
                </div>

                <div class="form-group">

                    <label>
                        Adoptiom Status
                    </label>

                    <input type="text"
                           value="<%= adoption.getStatus()%>"
                           readonly>

                </div>

                <div class="form-buttons">

                    <button type="submit"
                            class="edit-btn">

                        Update Adoption

                    </button>

                    <a href="${pageContext.request.contextPath}/ViewAdoptionServlet"
                       class="delete-btn">

                        Cancel

                    </a>

                </div>

            </form>

            <% } else { %>

            <p style="text-align:center; color:red;">
                Adoption record not found.
            </p>

            <% }%>

        </div>

        <%@ include file="../footer.jsp" %>

    </body>
</html>