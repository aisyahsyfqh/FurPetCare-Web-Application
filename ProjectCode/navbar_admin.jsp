<%-- 
    Document   : adminNavbar
    Created on : 8 Jun 2026
    Author     : ASUS
--%>


<%
    String currentPage
            = request.getRequestURI();
%>

<!DOCTYPE html>
<html lang="en">

    <head>

        <meta charset="UTF-8">

        <meta name="viewport"
              content="width=device-width, initial-scale=1.0">

        <title>Admin Navbar</title>

        <!-- GOOGLE FONT -->

        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap"
              rel="stylesheet">

        <style>


            *{
                margin:0;
                padding:0;
                box-sizing:border-box;
            }

            body{
                font-family:'Poppins', sans-serif;
            }

            /* ==================================================
            HEADER
            ================================================== */

            .top-bar{
                display:flex;

                align-items:center;

                justify-content:space-between;

                padding:14px 42px;

                background:
                    linear-gradient(
                    90deg,
                    #ADD8E6,
                    #ffffff
                    );

                border-bottom:2px solid #ADD8E6;

                box-shadow:
                    0 4px 10px rgba(25,25,112,0.10);

                position:relative;

                z-index:999;
            }

            /* ==================================================
            LOGO
            ================================================== */

            .logo{
                display:flex;

                align-items:center;

                gap:14px;

                font-size:32px;

                font-weight:700;

                color:#191970;
            }

            .logo img{
                width:60px;

                height:60px;

                object-fit:contain;
            }

            /* ==================================================
            NAVIGATION
            ================================================== */

            .nav{
                display:flex;

                align-items:center;

                gap:10px;
            }

            .nav a{
                text-decoration:none;

                color:#191970;

                font-size:14px;

                font-weight:600;

                padding:10px 18px;

                border-radius:30px;

                transition:0.25s ease;
            }

            /* ==================================================
            NAV HOVER
            ================================================== */

            .nav > a:hover,
            .dropdown > a:hover{
                background:
                    linear-gradient(
                    135deg,
                    #8ecae6,
                    #191970
                    );

                color:white;

                box-shadow:
                    0 4px 10px rgba(25,25,112,0.18);
            }

            /* ==================================================
            ACTIVE PAGE
            ================================================== */

            .nav a.active{
                background:
                    linear-gradient(
                    135deg,
                    #8ecae6,
                    #191970
                    );

                color:white;

                box-shadow:
                    0 4px 10px rgba(25,25,112,0.18);
            }

            /* ==================================================
            DROPDOWN
            ================================================== */

            .dropdown{
                position:relative;
            }

            .dropdown::after{
                content:"";

                position:absolute;

                left:0;

                top:100%;

                width:100%;

                height:10px;
            }

            /* ==================================================
            DROPDOWN MENU
            ================================================== */

            .dropdown-menu{
                display:none;

                position:absolute;

                top:calc(100% + 6px);

                left:50%;

                transform:translateX(-50%);

                background:white;

                border-radius:12px;

                min-width:210px;

                padding:6px;

                box-shadow:
                    0 6px 16px rgba(25,25,112,0.10);

                border:1px solid #eef3f8;

                z-index:999;

                animation:fadeIn 0.18s ease;
            }

            .dropdown:hover .dropdown-menu{
                display:block;
            }

            /* ==================================================
            DROPDOWN CARD
            ================================================== */

            .dropdown-card{
                display:flex !important;

                align-items:center;

                gap:8px;

                padding:8px !important;

                border-radius:10px;

                text-decoration:none;

                transition:0.2s;

                margin-bottom:3px;
            }

            .dropdown-card:last-child{
                margin-bottom:0;
            }

            /* ==================================================
            DROPDOWN LINE
            ================================================== */

            .dropdown-line{
                width:3px;

                height:28px;

                border-radius:10px;

                background:
                    linear-gradient(
                    180deg,
                    #8ecae6,
                    #191970
                    );

                flex-shrink:0;
            }

            /* ==================================================
            DROPDOWN TEXT
            ================================================== */

            .dropdown-text{
                display:flex;

                flex-direction:column;
            }

            .dropdown-text span{
                color:#191970;

                font-size:10px;

                font-weight:600;

                line-height:1.1;
            }

            .dropdown-text small{
                color:#7b8da3;

                font-size:7px;

                margin-top:1px;

                line-height:1.2;
            }

            /* ==================================================
            SUBNAV HOVER
            ================================================== */

            .dropdown-card:hover{
                background:#f8fbff;

                box-shadow:none;
            }

            .dropdown-card:hover span,
            .dropdown-card:hover small{
                color:#191970 !important;
            }

            /* ==================================================
            LOGOUT BUTTON
            ================================================== */

            .logout-btn{
                width:44px;

                height:44px;

                display:flex !important;

                align-items:center;

                justify-content:center;

                border-radius:50% !important;

                padding:0 !important;

                background:
                    linear-gradient(
                    135deg,
                    #8ecae6,
                    #191970
                    ) !important;

                color:white !important;

                box-shadow:
                    0 4px 12px rgba(217,4,41,0.20);
            }

            .logout-btn:hover{
                transform:translateY(-2px);

                box-shadow:
                    0 6px 14px rgba(217,4,41,0.26);
            }

            /* ==================================================
            ANIMATION
            ================================================== */

            @keyframes fadeIn{

                from{
                    opacity:0;

                    transform:
                        translateX(-50%)
                        translateY(6px);
                }

                to{
                    opacity:1;

                    transform:
                        translateX(-50%)
                        translateY(0);
                }

            }

            /* ==================================================
            RESPONSIVE
            ================================================== */

            @media(max-width:900px){

                .top-bar{
                    flex-direction:column;

                    gap:14px;

                    padding:18px;
                }

                .nav{
                    flex-wrap:wrap;

                    justify-content:center;
                }

            }

        </style>

    </head>

    <body>

        <header class="top-bar">

            <!-- ==================================================
            LOGO
            ================================================== -->

            <div class="logo">

                <img src="${pageContext.request.contextPath}/images/logo.png"
                     alt="Logo">

                <span>

                    Admin Panel

                </span>

            </div>

            <!-- ==================================================
            NAVIGATION
            ================================================== -->

            <nav class="nav">

                <!-- DASHBOARD -->

                   <a class="<%= currentPage.contains("home_admin")
                ? "active"
                : ""%>"

                   href="${pageContext.request.contextPath}/jsp/admin/home_admin.jsp">

                    Dashboard

                </a>

                <!-- ================= ADOPTIONS ================= -->

                <div class="dropdown">

                    <a class="<%= currentPage.contains("Adoption")
                            || currentPage.contains("adoption")
                            || currentPage.contains("publishPet")
                    ? "active"
                    : ""%>"

                       href="${pageContext.request.contextPath}/ViewAdoptionServlet">

                        Adoptions

                    </a>

                    <!-- DROPDOWN -->

                    <div class="dropdown-menu">

                        <!-- PUBLISH PET -->

                        <a class="dropdown-card"

                           href="${pageContext.request.contextPath}/jsp/adoption/publishPet.jsp">

                            <div class="dropdown-line"></div>

                            <div class="dropdown-text">

                                <span>

                                    Publish Pet

                                </span>

                                <small>

                                    Add pets for adoption

                                </small>

                            </div>

                        </a>

                    </div>

                </div>

                <!-- VETERINARY -->

                <a class="<%= currentPage.contains("Appointment")
                || currentPage.contains("veterinary")
                ? "active"
                : ""%>"

                   href="${pageContext.request.contextPath}/ViewAppointmentServlet">

                    Veterinary

                </a>

                <!-- LOST & FOUND -->

                <a class="<%= currentPage.contains("Report")
                || currentPage.contains("lostfound")
                ? "active"
                : ""%>"

                   href="${pageContext.request.contextPath}/ViewReportServlet">

                    Lost & Found

                </a>


                <!-- LOGOUT -->

                <a class="logout-btn"

                   href="${pageContext.request.contextPath}/jsp/login.jsp">

                    <svg xmlns="http://www.w3.org/2000/svg"
                         width="18"
                         height="18"
                         fill="currentColor"
                         viewBox="0 0 16 16">

                    <path d="M10.5 8a.5.5 0 0 1 .5-.5h3.793l-1.147-1.146a.5.5 0 1 1 .708-.708l2 2a.5.5 0 0 1 0 .708l-2 2a.5.5 0 0 1-.708-.708L14.293 8.5H11a.5.5 0 0 1-.5-.5z"/>

                    <path d="M4 1a2 2 0 0 0-2 2v10a2 2 0 0 0 2 2h4.5a.5.5 0 0 0 0-1H4a1 1 0 0 1-1-1V3a1 1 0 0 1 1-1h4.5a.5.5 0 0 0 0-1H4z"/>

                    </svg>

                </a>

            </nav>

        </header>

    </body>

</html>