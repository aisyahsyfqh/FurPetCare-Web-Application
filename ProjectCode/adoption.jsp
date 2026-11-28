
<%@ page import="java.util.List" %>
<%@ page import="com.lab.model.Pet" %>
<%@ page import="com.lab.dao.PetDAO" %>

<%
    PetDAO petDAO
            = new PetDAO();

    List<Pet> petList
            = petDAO.selectAllPets();
%>

<!DOCTYPE html>
<html lang="en">

    <head>

        <meta charset="UTF-8">

        <meta name="viewport"
              content="width=device-width, initial-scale=1.0">

        <title>FurPetCare | Adoption</title>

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
              href="${pageContext.request.contextPath}/css/adoption.css">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/footer.css">

    </head>

    <body>

        <!-- ================= NAVBAR ================= -->

        <%@ include file="../navbar.jsp" %>

        <!-- ================= HERO SECTION ================= -->

        <section class="hero">

            <div class="hero-text">

                <h2>

                    Adopt Your Pet Now

                </h2>

                <p>

                    At FurPetCare, we connect loving families
                    with adorable pets waiting for a home.

                    Whether you're looking for a playful puppy,
                    a curious kitten, or a loyal companion,
                    our platform provides detailed profiles,
                    health information, and care tips for each pet.

                    <br><br>

                    Explore the different breeds,
                    learn about their needs,
                    and find your perfect match today.

                    Together, we can give these pets
                    the loving homes they deserve.

                </p>

                <div class="search-bar">

                    <button class="browse-btn"
                            onclick="scrollToPets()">

                        Browse Our Available Pets

                    </button>

                </div>

            </div>

            <!-- HERO IMAGE -->

            <div class="hero-image">

                <img src="${pageContext.request.contextPath}/images/adopt.png"
                     alt="Adopt Pet">

            </div>

        </section>

        <!-- ================= PET LIST SECTION ================= -->

        <section class="pet-list"
                 id="petSection">

            <h2>

                Available Pets For Adoption

            </h2>

            <div class="pet-cards">

                <%                    if (petList != null
                            && !petList.isEmpty()) {

                        for (Pet pet : petList) {
                %>

                <!-- ================= PET CARD ================= -->

                <div class="pet-card">

                    <!-- IMAGE -->

                    <div class="pet-image">

                        <img src="<%= request.getContextPath()%>/images/<%= pet.getImage()%>"
                             alt="Pet">

                    </div>

                    <!-- PET NAME -->

                    <h3>

                        <%= pet.getPetName()%>

                    </h3>

                    <!-- PET DETAILS -->

                    <ul>

                        <li>

                            Pet ID:
                            <%= pet.getPetId()%>

                        </li>

                        <li>

                            Breed:
                            <%= pet.getBreed()%>

                        </li>

                        <li>

                            Age:
                            <%= pet.getAge()%>

                        </li>

                        <li>

                            Gender:
                            <%= pet.getGender()%>

                        </li>

                        <li>

                            Description:
                            <%= pet.getDescription()%>

                        </li>

                    </ul>

                </div>

                <%
                    }

                } else {
                %>

                <!-- ================= EMPTY ================= -->

                <p style="
                   width:100%;
                   text-align:center;
                   color:#7b8da3;
                   font-weight:600;
                   padding:40px;">

                    No pets available for adoption.

                </p>

                <%
                    }
                %>

            </div>

        </section>

        <!-- ================= ADOPTION SECTION ================= -->

        <section class="adoption-section">

            <!-- ================= SHELTER SEARCH ================= -->

            <div class="shelter-search">

                <div class="search-bar">

                    <input type="text"
                           id="locationInput"
                           placeholder="Enter your area or location...">

                    <button type="button"
                            class="search-shelter-btn"
                            onclick="updateMap()">

                        Search Shelter

                    </button>

                </div>

                <!-- ================= MAP ================= -->

                <div class="map">

                    <iframe
                        id="mapFrame"
                        title="Google Map"
                        width="100%"
                        height="350"
                        style="border:0;"
                        loading="lazy"
                        referrerpolicy="no-referrer-when-downgrade"
                        src="https://www.google.com/maps?q=animal%20shelter%20malaysia&output=embed">

                    </iframe>

                </div>

            </div>

            <!-- ================= ADOPTION FORM ================= -->

            <div class="adoption-form">

                <h3>

                    Adoption Form

                </h3>

                <form action="${pageContext.request.contextPath}/AddAdoptionServlet"
                      method="post">

                    <input type="text"
                           name="name"
                           placeholder="Your Name"
                           required>

                    <input type="text"
                           name="petId"
                           placeholder="Pet ID"
                           required>

                    <input type="email"
                           name="email"
                           placeholder="Email Address"
                           required>

                    <input type="tel"
                           name="contactNumber"
                           placeholder="Phone Number"
                           required>

                    <input type="date"
                           name="adoptionDate"
                           required>

                    <button type="submit">

                        Submit Adoption Request

                    </button>

                </form>

            </div>

        </section>

        <!-- ================= FOOTER ================= -->

        <%@ include file="../footer.jsp" %>

        <!-- ================= JAVASCRIPT ================= -->

        <script>

            function scrollToPets() {

                const petSection =
                        document.getElementById(
                                "petSection"
                                );

                petSection.style.display =
                        "block";

                petSection.scrollIntoView({
                    behavior: "smooth"
                });

            }

            function updateMap() {

                const location =
                        document.getElementById(
                                "locationInput"
                                ).value;

                const mapFrame =
                        document.getElementById(
                                "mapFrame"
                                );

                if (location.trim() !== "") {

                    const query =
                            encodeURIComponent(
                                    "animal shelter near "
                                    + location
                                    );

                    mapFrame.src =
                            "https://www.google.com/maps?q="
                            + query
                            + "&output=embed";

                } else {

                    alert(
                            "Please enter a location or area."
                            );

                }

            }

        </script>

        <!-- Bootstrap JS -->

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js">

        </script>

    </body>

</html>