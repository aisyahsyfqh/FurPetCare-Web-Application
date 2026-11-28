<%-- 
    Document   : contact
    Created on : 9 Jun 2026, 2:12:16 am
    Author     : ASUS
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">

    <head>

        <meta charset="UTF-8">

        <meta name="viewport"
              content="width=device-width, initial-scale=1.0">

        <title>Contact Us | FurPetCare</title>

        <!-- GOOGLE FONT -->

        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap"
              rel="stylesheet">

        <!-- CSS -->

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/navbar.css">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/contact.css">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/footer.css">

    </head>

    <body>


        <%@ include file="navbar.jsp" %>

        <!-- ================= CONTACT HERO ================= -->

        <section class="contact-hero">

            <div class="hero-content">

                <!-- ================= LEFT TEXT ================= -->

                <div class="hero-text">

                    <h1>

                        Contact FurPetCare

                    </h1>

                    <p>

                        FurPetCare is a platform dedicated to helping pet owners
                        access trusted veterinary care, adoption services,
                        rescue support, and lost pet assistance.

                    </p>

                    <p>

                        We aim to create a safe and caring environment
                        where pets receive proper care, love,
                        and attention from the community.

                    </p>

                    <!-- ================= CONTACT INFO ================= -->

                    <div class="contact-info">

                        <!-- WHATSAPP -->

                        <a href="#">

                            📱 WhatsApp :
                            +60 12-345 6789

                        </a>

                        <!-- INSTAGRAM -->

                        <a href="#">

                            📸 Instagram :
                            @furpetcare

                        </a>

                        <!-- FACEBOOK -->

                        <a href="#">

                            📘 Facebook :
                            FurPetCare Official

                        </a>

                        <!-- TWITTER -->

                        <a href="#">

                            🐦 Twitter/X :
                            @furpetcare

                        </a>

                    </div>

                </div>

                <!-- ================= RIGHT IMAGE ================= -->

                <div class="hero-image">

                    <img src="${pageContext.request.contextPath}/images/vet.png"
                         alt="FurPetCare Building">

                </div>

            </div>

        </section>

        <!-- ================= ABOUT SECTION ================= -->

        <section class="about-section">

            <div class="about-box">

                <h2>

                    Why FurPetCare?

                </h2>

                <p>

                    FurPetCare was created to make pet care easier,
                    safer, and more accessible for everyone.
                    From adoption services and veterinary support
                    to lost pet assistance, our goal is to build
                    a caring community where every pet receives
                    the love and protection they deserve.

                </p>

                <!-- ================= SERVICES ================= -->

                <div class="service-container">

                    <!-- SERVICE 1 -->

                    <div class="service-card">

                        <h3>

                            🐾 Adoption

                        </h3>

                        <p>

                            Helping pets find loving and caring homes.

                        </p>

                    </div>

                    <!-- SERVICE 2 -->

                    <div class="service-card">

                        <h3>

                            🏥 Veterinary

                        </h3>

                        <p>

                            Access trusted veterinary clinics and pet healthcare.

                        </p>

                    </div>

                    <!-- SERVICE 3 -->

                    <div class="service-card">

                        <h3>

                            🔍 Lost & Found

                        </h3>

                        <p>

                            Helping reunite missing pets with their owners.

                        </p>

                    </div>

                    <!-- SERVICE 4 -->

                    <div class="service-card">

                        <h3>

                            ❤️ Pet Community

                        </h3>

                        <p>

                            Building a caring and supportive pet community.

                        </p>

                    </div>

                </div>

            </div>

        </section>

        <!-- ================= CONTACT FORM SECTION ================= -->

        <section class="contact-section">

            <div class="contact-wrapper">

                <!-- ================= CONTACT FORM ================= -->

                <div class="contact-form">

                    <h2>

                        Contact Form

                    </h2>

                    <form>

                        <!-- NAME -->

                        <input type="text"
                               placeholder="Enter your name"
                               required>

                        <!-- EMAIL -->

                        <input type="email"
                               placeholder="Enter your email"
                               required>

                        <!-- SUBJECT -->

                        <input type="text"
                               placeholder="Subject"
                               required>

                        <!-- MESSAGE -->

                        <input type="text"
                               placeholder="Your message"
                               required>

                        <!-- BUTTON -->

                        <button type="submit">

                            Submit Message

                        </button>

                    </form>

                </div>

                <!-- ================= USER SUGGESTIONS ================= -->

                <div class="suggestion-box">

                    <h2>

                        User Suggestions

                    </h2>

                    <ul>

                        <li>

                            <strong>

                                Adoption Feature

                            </strong>

                            <br>

                            The adoption page is very helpful and easy to use.

                        </li>

                        <li>

                            <strong>

                                Veterinary Support

                            </strong>

                            <br>

                            Please add more veterinary clinics in the future.

                        </li>

                        <li>

                            <strong>

                                Lost Pet Reports

                            </strong>

                            <br>

                            The lost and found system makes it easier to find pets.

                        </li>

                    </ul>

                </div>

            </div>

        </section>

        <%@ include file="footer.jsp" %>

    </body>

</html>