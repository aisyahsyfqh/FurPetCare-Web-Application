<%-- 
    Document   : footer.jsp
    Created on : 1 May 2026, 7:12:57?pm
    Author     : ASUS
--%>

<!DOCTYPE html>
<html lang="en">
    <head>

        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <title>Footer</title>

        <!-- GOOGLE FONT -->
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">

        <style>

            /* ================= BASIC RESET ================= */
            *{
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }

            /* ================= BODY ================= */
            body{
                font-family: 'Poppins', sans-serif;
                background-color: #f7faff;
                color: #2f3e4e;
                line-height: 1.8;
                font-size: 15px;
            }

            /* ================= GLOBAL HEADERS ================= */
            h3{
                font-weight: 700;
                color: #191970;
                letter-spacing: 0.5px;
                margin-bottom: 10px;
            }

            h4{
                font-weight: 600;
                color: #2f5fa7;
                margin-bottom: 8px;
            }

            /* ================= PARAGRAPH ================= */
            p{
                font-size: 14.5px;
                font-weight: 400;
                color: #445b73;
                line-height: 1.8;
            }

            /* ================= FOOTER ================= */
            .footer{
                background: linear-gradient(180deg, #ADD8E6, #fdfefe);
                color: #2f3e4e;
                padding: 45px 20px 20px;
                margin-top: 50px;
            }

            .footer-container{
                display: flex;
                flex-wrap: wrap;
                justify-content: space-between;
                gap: 30px;
                max-width: 1200px;
                margin: auto;
            }

            .footer-about,
            .footer-nav,
            .footer-contact{
                flex: 1;
                min-width: 220px;
            }

            .footer h3{
                font-size: 24px;
                font-weight: 700;
                color: #191970;
                margin-bottom: 15px;
            }

            .footer h4{
                font-size: 18px;
                font-weight: 600;
                color: #2f5fa7;
                margin-bottom: 10px;
            }

            .footer p,
            .footer li{
                font-size: 14px;
                line-height: 1.7;
                color: #445b73;
            }

            /* ================= FOOTER NAV ================= */
            .footer-nav ul{
                list-style: none;
            }

            .footer-nav ul li{
                margin-bottom: 8px;
            }

            .footer-nav ul li a{
                text-decoration: none;
                color: #191970;
                transition: color 0.3s;
            }

            .footer-nav ul li a:hover{
                color: #ADD8E6;
            }

            /* ================= SOCIAL ICONS ================= */
            .social-icons{
                margin-top: 12px;
                display: flex;
                align-items: center;
                gap: 16px;
            }

            .social-icons a{
                display: inline-block;
            }

            .social-icons img{
                width: 36px;
                height: 36px;
                object-fit: contain;
                opacity: 0.9;
                transition: 0.3s;
                cursor: pointer;
            }

            .social-icons img:hover{
                opacity: 1;
                transform: scale(1.1);
            }

            /* ================= FOOTER BOTTOM ================= */
            .footer-bottom{
                text-align: center;
                margin-top: 30px;
                font-size: 13px;
                border-top: 1px solid #fdfefe;
                padding-top: 12px;
                color: #191970;
            }

            /* ================= RESPONSIVE ================= */
            @media (max-width: 900px){

                .footer-container{
                    flex-direction: column;
                    align-items: center;
                    text-align: center;
                }

                .footer-about,
                .footer-nav,
                .footer-contact{
                    min-width: auto;
                }

                .social-icons{
                    justify-content: center;
                }

            }

        </style>

    </head>

    <body>

        <!-- ================= FOOTER ================= -->
        <footer class="footer">

            <div class="footer-container">

                <!-- ABOUT -->
                <div class="footer-about">

                    <h3>FurPetCare</h3>

                    <p>
                        Dedicated to your pets happiness and well-being,
                        connecting pet lovers with trusted services,
                        compassionate care, and a supportive community
                        for every stage of your pets life.
                    </p>

                </div>

                <!-- NAVIGATION -->
                <div class="footer-nav">

                    <h4>Quick Links</h4>

                    <ul>

                        <li>
                            <a href="${pageContext.request.contextPath}/jsp/home.jsp">
                                Home
                            </a>
                        </li>

                        <li>
                            <a href="${pageContext.request.contextPath}/jsp/adoption/adoptionList.jsp">
                                Adopt
                            </a>
                        </li>

                        <li>
                            <a href="${pageContext.request.contextPath}/jsp/veterinary/appointmentList.jsp">
                                Veterinary
                            </a>
                        </li>

                        <li>
                            <a href="${pageContext.request.contextPath}/jsp/lostfound/reportList.jsp">
                                Lost & Found
                            </a>
                        </li>

                        <li>
                            <a href="${pageContext.request.contextPath}/jsp/checkstatus.jsp">
                                Check Status
                            </a>
                        </li>

                        <li>
                            <a href="${pageContext.request.contextPath}/jsp/contact.jsp">
                                Contact Us
                            </a>
                        </li>

                    </ul>

                </div>

                <!-- CONTACT -->
                <div class="footer-contact">

                    <h4>Contact Us</h4>

                    <p>
                        Email:
                        <a href="mailto:furpetcare@gmail.com">
                            furpetcare@gmail.com
                        </a>
                    </p>

                    <p>
                        Phone: +60 12-345 6789
                    </p>

                    <!-- SOCIAL ICONS -->
                    <div class="social-icons">

                        <a href="https://www.facebook.com/petshealthamansuria/">

                            <img src="${pageContext.request.contextPath}/images/facebook.png"
                                 alt="Facebook">

                        </a>

                        <a href="https://www.instagram.com/explore/locations/755103371330069/pets-health-veterinary-clinic-and-surgery/">

                            <img src="${pageContext.request.contextPath}/images/instagram.png"
                                 alt="Instagram">

                        </a>

                        <a href="https://x.com/GillsVetClinic">

                            <img src="${pageContext.request.contextPath}/images/twitter.png"
                                 alt="Twitter">

                        </a>

                    </div>

                </div>

            </div>

            <!-- FOOTER BOTTOM -->
            <div class="footer-bottom">

                <p>
                    &copy; 2025 FurPetCare. All Rights Reserved.
                </p>

            </div>

        </footer>

    </body>
</html>