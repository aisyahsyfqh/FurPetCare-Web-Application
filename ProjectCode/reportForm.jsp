<%-- 
    Document   : reportForm
    Created on : 8 Jun 2026
    Author     : ASUS
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">

    <head>

        <meta charset="UTF-8">

        <meta name="viewport"
              content="width=device-width, initial-scale=1.0">

        <title>FurPetCare | Report Lost Pet</title>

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
              href="${pageContext.request.contextPath}/css/footer.css">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/lostfound.css">

    </head>

    <body>


        <%@ include file="/jsp/navbar.jsp" %>

        <!-- ================= FORM SECTION ================= -->

        <section class="lost-form-page">

            <div class="lost-form-container">

                <!-- LEFT SIDE -->

                <div class="lost-form-info">

                    <h1>

                        Report Lost & Found Pet

                    </h1>

                    <p>

                        Help reunite pets with their owners by sharing
                        accurate information and clear pet images.

                    </p>

                    <p>

                        Your report will be visible to the FurPetCare
                        community and may help someone locate their pet faster.

                    </p>

                    <img src="${pageContext.request.contextPath}/images/lost1.jpg"
                         alt="Lost Pet">

                </div>

                <!-- RIGHT SIDE -->

                <div class="lost-form-box">

                    <h2>

                        Submit Report

                    </h2>

                    <form action="${pageContext.request.contextPath}/AddReportServlet"
                          method="post"
                          enctype="multipart/form-data">

                        <!-- FULL NAME -->

                        <label>

                            Full Name

                        </label>

                        <input type="text"
                               name="fullName"
                               placeholder="Enter your full name"
                               required>

                        <!-- EMAIL -->

                        <label>

                            Email Address

                        </label>

                        <input type="email"
                               name="email"
                               placeholder="Enter your email address"
                               required>

                        <!-- STATUS -->

                        <label>

                            Status

                        </label>

                        <select name="status"
                                required>

                            <option value="">

                                Select status

                            </option>

                            <option value="Lost">

                                Lost

                            </option>

                            <option value="Found">

                                Found

                            </option>

                        </select>

                        <!-- AREA -->

                        <label>

                            Area / Location

                        </label>

                        <select name="area"
                                required>

                            <option value="">

                                Select area

                            </option>

                            <option>Putrajaya</option>
                            <option>Kuala Lumpur</option>
                            <option>Selangor</option>
                            <option>Johor</option>
                            <option>Penang</option>
                            <option>Perak</option>
                            <option>Sabah</option>
                            <option>Sarawak</option>

                        </select>

                        <!-- DESCRIPTION -->

                        <label>

                            Description

                        </label>

                        <textarea name="description"
                                  placeholder="Describe your pet, colour, breed, last seen location and other details..."
                                  required>
                        </textarea>

                        <!-- IMAGE -->

                        <label>

                            Upload Pet Image

                        </label>

                        <input type="file"
                               name="petImage"
                               accept="image/*"
                               required>

                        <!-- BUTTON -->

                        <button type="submit">

                            Submit Report

                        </button>

                    </form>

                </div>

            </div>

        </section>


        <%@ include file="/jsp/footer.jsp" %>

    </body>

</html>