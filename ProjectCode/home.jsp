
<!DOCTYPE html>
<html lang="en">
    <head>

        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <title>FurPetCare | Home</title>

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
              href="${pageContext.request.contextPath}/css/home.css">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/footer.css">

    </head>

    <body>

        <!-- ================= NAVBAR ================= -->
        <%@ include file="navbar.jsp" %>

        <!-- ================= IMPACT SECTION ================= -->
        <section class="impact-section">

            <div class="impact-container">

                <!-- LEFT SIDE -->
                <div class="impact-left">

                    <h2>Building a Better Future for Pets</h2>

                    <p>
                        Every adoption brings joy, every reunion heals hearts.
                        FurPetCare is more than a platform ?
                        it?s a community dedicated to giving pets the love,
                        care, and homes they deserve.
                    </p>

                    <div class="impact-stats">

                        <div class="stat-card">

                            <h3>1,250+</h3>

                            <p>Happy Pets Adopted</p>

                        </div>

                        <div class="stat-card">

                            <h3>340</h3>

                            <p>Homeless Pets Waiting</p>

                        </div>

                    </div>

                </div>

                <!-- RIGHT SIDE -->
                <div class="impact-right">

                    <img src="${pageContext.request.contextPath}/images/home.jpeg"
                         alt="Pets cared and loved">

                </div>

            </div>

        </section>

        <%@ include file="footer.jsp" %>

        <!-- Bootstrap JS -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js">
        </script>

    </body>
</html>