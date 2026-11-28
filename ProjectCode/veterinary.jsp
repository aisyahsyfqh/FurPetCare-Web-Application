<%-- 
    Document   : veterinary
    Created on : 8 Jun 2026, 3:33:23 pm
    Author     : ASUS
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">
    <head>

        <meta charset="UTF-8">

        <meta name="viewport"
              content="width=device-width, initial-scale=1.0">

        <title>FurPetCare | Veterinary</title>

        <!-- Bootstrap CSS -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
              rel="stylesheet">

        <!-- Google Font -->
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap"
              rel="stylesheet">

        <!-- CSS -->
        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/navbar.css">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/veterinary.css">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/footer.css">

    </head>

    <body>

        <%@ include file="../navbar.jsp" %>

        <section class="page-title">
            <h1>Veterinary Services</h1>
            <p>Find trusted veterinary care and book appointments instantly</p>
        </section>

        <!-- ================= INTRO SECTION ================= -->
        <section class="intro-section">

            <div class="clinic-intro-card row">

                <div class="col-lg-5">
                    <img src="${pageContext.request.contextPath}/images/vet_fpc.png"
                         class="clinic-image"
                         alt="FurPetCare Clinic">
                </div>

                <div class="col-lg-7 clinic-content">

                    <h2>FurPetCare Veterinary Clinic</h2>

                    <p>
                        At FurPetCare, we provide professional and compassionate veterinary services
                        to ensure your pets live a healthy and happy life.
                    </p>

                    <p>
                        We focus on preventive care, early diagnosis, and effective treatment.
                    </p>

                    <div class="info-box">

                        <div>
                            <h4>⭐ Why Choose Us?</h4>
                            <ul>
                                <li>Certified Veterinary Doctors</li>
                                <li>24/7 Emergency Support</li>
                                <li>Modern Medical Equipment</li>
                            </ul>
                        </div>

                        <div>
                            <h4>🐾 Services</h4>
                            <ul>
                                <li>Vaccination</li>
                                <li>Health Checkup</li>
                                <li>Surgery Consultation</li>
                            </ul>
                        </div>

                    </div>

                </div>

            </div>

        </section>

        <!-- ================= BOOKING & MAP ================= -->
        <section class="booking-map">

            <!-- BOOKING FORM -->
            <div class="booking">

                <h3>Book Consultation</h3>

                <p class="subtext">
                    Fill in your details and our veterinary team will contact you shortly.
                </p>

                <form id="bookingForm"
                      action="${pageContext.request.contextPath}/AddAppointmentServlet"
                      method="post">

                    <label>Owner Name</label>
                    <input type="text" name="ownerName" required>

                    <label>Phone Number</label>
                    <input type="text" name="phoneNumber" required>

                    <label>Pet Name</label>
                    <input type="text" name="petName" required>

                    <label>Pet Type</label>
                    <select name="petType" required>
                        <option value="">Select Pet Type</option>
                        <option>Cat</option>
                        <option>Dog</option>
                        <option>Rabbit</option>
                        <option>Bird</option>
                        <option>Others</option>
                    </select>

                    <label>Consultation Date</label>
                    <input type="date" name="appointmentDate" required>

                    <label>Consultation Time</label>
                    <input type="time" name="appointmentTime" required>

                    <label>Description of Pet Condition</label>

                    <textarea name="description"
                              rows="5"
                              placeholder="Describe your pet's condition..."
                              required></textarea>

                    <button type="submit">
                        Book Consultation
                    </button>

                </form>

            </div>

            <!-- MAP -->
            <div class="map">

                <h3>Veterinary Near You</h3>

                <p class="subtext">
                    Search your area to find the nearest veterinary clinic instantly
                </p>

                <div class="map-search">

                    <input type="text"
                           id="locationSearch"
                           placeholder="Search area (e.g. Kuala Terengganu)">

                    <button type="button" onclick="searchLocation()">
                        Search
                    </button>

                </div>

                <div class="map-container">

                    <iframe id="mapFrame"
                            src="https://www.google.com/maps?q=veterinary+clinic+malaysia&output=embed">
                    </iframe>

                </div>

                <div class="map-extra">

                    <h4>📍 Popular Nearby Areas</h4>

                    <div class="tags">
                        <span>Kuala Terengganu</span>
                        <span>Batu Rakit</span>
                        <span>Manir</span>
                        <span>Gong Badak</span>
                    </div>

                </div>

            </div>

        </section>

        <%@ include file="../footer.jsp" %>

        <!-- ================= JS ================= -->
        <script>

            document.getElementById("bookingForm")
                    .addEventListener("submit", function () {
                        alert("Booking submitted successfully!");
                    });

            function searchLocation() {
                let area = document.getElementById("locationSearch").value;

                if (area.trim() === "") {
                    alert("Please enter an area");
                    return;
                }

                let url = "https://www.google.com/maps?q="
                        + encodeURIComponent(area + " veterinary clinic")
                        + "&output=embed";

                document.getElementById("mapFrame").src = url;
            }

        </script>

    </body>
</html>