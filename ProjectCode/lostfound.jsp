<%-- 
    Document   : lostfound
    Created on : 8 Jun 2026
    Author     : ASUS
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html lang="en">

    <head>

        <meta charset="UTF-8">

        <meta name="viewport"
              content="width=device-width, initial-scale=1.0">

        <title>FurPetCare | Lost and Found</title>

        <!-- GOOGLE FONT -->

        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap"
              rel="stylesheet">

        <!-- BOOTSTRAP -->

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
              rel="stylesheet">

        <!-- CSS -->

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/navbar.css">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/lostfound.css">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/footer.css">

    </head>

    <body>

        <%
            int totalLost = 0;

            int totalFound = 0;

            try {

                Class.forName("com.mysql.cj.jdbc.Driver");

                Connection totalConn
                        = DriverManager.getConnection(
                                "jdbc:mysql://localhost:3306/furpetcare",
                                "root",
                                ""
                        );

                // ================= TOTAL LOST =================
                String lostSql
                        = "SELECT COUNT(*) FROM lost_found_report WHERE status='Lost'";

                PreparedStatement lostPs
                        = totalConn.prepareStatement(lostSql);

                ResultSet lostRs
                        = lostPs.executeQuery();

                if (lostRs.next()) {

                    totalLost = lostRs.getInt(1);

                }

                // ================= TOTAL FOUND =================
                String foundSql
                        = "SELECT COUNT(*) FROM lost_found_report WHERE status='Found'";

                PreparedStatement foundPs
                        = totalConn.prepareStatement(foundSql);

                ResultSet foundRs
                        = foundPs.executeQuery();

                if (foundRs.next()) {

                    totalFound = foundRs.getInt(1);

                }

                lostRs.close();
                lostPs.close();

                foundRs.close();
                foundPs.close();

                totalConn.close();

            } catch (Exception e) {

                e.printStackTrace();

            }
        %>


        <%@ include file="/jsp/navbar.jsp" %>

        <!-- ================= HERO SECTION ================= -->

        <section class="lostfound-hero-section">

            <!-- LEFT INFO -->

            <div class="lostfound-info">
                <h1 style="font-size:48px;">

                    LOST AND FOUND

                </h1>
                <h2>

                    Helping Pets Find Their Way Home

                </h2>

                <p>

                    Every year, many pets go missing due to accidents,
                    disasters, or unexpected situations.

                </p>

                <p>

                    Through this platform, we aim to reunite lost pets
                    with their owners as quickly and safely as possible.

                </p>

                <!-- BUTTON -->

                <div class="lostfound-button-section">

                    <a class="lostfound-btn"

                       href="${pageContext.request.contextPath}/jsp/lostfound/reportForm.jsp">

                        Report Lost / Found Pet

                    </a>

                </div>

            </div>

            <!-- RIGHT STATUS -->

            <div class="lostfound-status-wrapper">

                <!-- LOST -->

                <div class="lostfound-status-box">

                    <div class="lostfound-image-placeholder">

                        <img src="${pageContext.request.contextPath}/images/lostkucing.jpg"
                             alt="Missing Pet">

                    </div>

                    <div class="lostfound-image-label">

                        Missing

                    </div>

                    <div class="lostfound-total-info">

                        <p>

                            Total Missing Pets

                        </p>

                        <p>

                            <%= totalLost%>

                        </p>

                    </div>

                </div>

                <!-- FOUND -->

                <div class="lostfound-status-box">

                    <div class="lostfound-image-placeholder">

                        <img src="${pageContext.request.contextPath}/images/lostanjing.jpg"
                             alt="Found Pet">

                    </div>

                    <div class="lostfound-image-label">

                        Found

                    </div>

                    <div class="lostfound-total-info">

                        <p>

                            Total Found Pets

                        </p>

                        <p>

                            <%= totalFound%>

                        </p>

                    </div>

                </div>

            </div>

        </section>

        <!-- ================= REPORT SECTION ================= -->

        <section class="lostfound-report-section">

            <h2>

                Recent Lost Pet Reports

            </h2>

            <p class="lostfound-report-text">

                View recently submitted lost pet reports
                from the FurPetCare community.

            </p>

            <div class="lostfound-report-container">

                <%
                    try {

                        Class.forName("com.mysql.cj.jdbc.Driver");

                        Connection conn
                                = DriverManager.getConnection(
                                        "jdbc:mysql://localhost:3306/furpetcare",
                                        "root",
                                        ""
                                );

                        String sql
                                = "SELECT * FROM lost_found_report ORDER BY report_id DESC";

                        PreparedStatement ps
                                = conn.prepareStatement(sql);

                        ResultSet rs
                                = ps.executeQuery();

                        while (rs.next()) {
                %>

                <!-- CARD -->

                <div class="lostfound-report-card">

                    <!-- IMAGE -->

                    <div class="lostfound-report-image">

                        <img src="${pageContext.request.contextPath}/images/<%= rs.getString("pet_image")%>"
                             alt="Pet Image">

                    </div>

                    <!-- CONTENT -->

                    <div class="lostfound-report-content">

                        <h3>

                            <%= rs.getString("full_name")%>

                        </h3>

                        <p>

                            <strong>Status:</strong>

                            <%= rs.getString("status")%>

                        </p>

                        <p>

                            <strong>Area:</strong>

                            <%= rs.getString("area")%>

                        </p>

                        <p>

                            <strong>Description:</strong>

                            <%= rs.getString("description")%>

                        </p>

                    </div>

                </div>

                <%
                        }

                        rs.close();
                        ps.close();
                        conn.close();

                    } catch (Exception e) {

                        out.println(
                                "<p style='color:red;text-align:center;'>"
                                + e.getMessage()
                                + "</p>"
                        );
                    }
                %>

            </div>

        </section>

        <!-- ================= FOOTER ================= -->

        <%@ include file="/jsp/footer.jsp" %>

    </body>

</html>