<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.lab.model.Adoption"%>

<%
    List<Adoption> adoptionList
            = (List<Adoption>) request.getAttribute("adoptionList");
%>

<!DOCTYPE html>
<html>
    <head>

        <title>View Adoption</title>

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/navbar.css">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/lostfound.css">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/footer.css">



    </head>

    <body>

        <%@ include file="../navbar.jsp" %>

        <section class="report-table-section">

            <!-- TITLE -->

            <h2 style="text-align:center;">

                Adoption Application

            </h2>

            <!-- DESCRIPTION -->

            <p style="text-align:center;">

                View and manage your recently submitted adoption pet form
                <br></br>

            </p>
            <div class="table-wrapper">

                <table class="report-table">

                    <thead>
                        <tr>
                            <th>Pet Image</th>
                            <th>Pet ID</th>
                            <th>Pet Name</th>
                            <th>Applicant</th>
                            <th>Email</th>
                            <th>Contact</th>
                            <th>Adoption Date</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>

                    <tbody>

                        <%                if (adoptionList != null && !adoptionList.isEmpty()) {

                                for (Adoption adoption : adoptionList) {
                        %>

                        <tr>

                            <td>

                                <%
                                    if (adoption.getPetImage() != null
                                            && !adoption.getPetImage().isEmpty()) {
                                %>

                                <img
                                    src="<%= request.getContextPath()%>/images/<%= adoption.getPetImage()%>"
                                    class="table-pet-image"
                                    alt="Pet Image">

                                <%
                                } else {
                                %>

                                No Image

                                <%
                                    }
                                %>

                            </td>

                            <td><%= adoption.getPetId()%></td>

                            <td><%= adoption.getPetName() != null ? adoption.getPetName() : "-"%></td>

                            <td><%= adoption.getName()%></td>

                            <td><%= adoption.getEmail()%></td>

                            <td><%= adoption.getContactNumber()%></td>

                            <td><%= adoption.getAdoptionDate()%></td>

                            <td><%= adoption.getStatus()%></td>

                            <td>

                                <div class="table-buttons">

                                    <a href="<%= request.getContextPath()%>/EditAdoptionServlet?id=<%= adoption.getAdoptionId()%>"
                                       class="browse-btn">

                                        Update

                                    </a>

                                    <a href="<%= request.getContextPath()%>/DeleteAdoptionServlet?id=<%= adoption.getAdoptionId()%>"
                                       class="delete-table-btn"
                                       onclick="return confirm('Are you sure you want to delete this adoption application?');">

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

                            <td colspan="9"
                                style="text-align:center; padding:20px;">

                                No adoption applications found.

                            </td>

                        </tr>

                        <%
                            }
                        %>

                    </tbody>

                </table>

            </div>
            <div style="text-align:center; margin-top:25px;">

                <a href="${pageContext.request.contextPath}/jsp/adoption/adoption.jsp"
                   class="browse-btn">

                    Book New Adoption

                </a>

            </div>

        </section>

        <%@ include file="../footer.jsp" %>

    </body>
</html>