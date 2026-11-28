<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@ page import="java.util.List" %>
<%@ page import="com.lab.model.Pet" %>
<%@ page import="com.lab.dao.PetDAO" %>

<%
    PetDAO petDAO = new PetDAO();

    List<Pet> petList
            = petDAO.selectAllPets();
%>

<!DOCTYPE html>
<html lang="en">

    <head>

        <meta charset="UTF-8">

        <meta name="viewport"
              content="width=device-width, initial-scale=1.0">

        <title>

            Publish Pet

        </title>

        <!-- GOOGLE FONT -->

        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap"
              rel="stylesheet">

        <style>

            *{
                margin:0;
                padding:0;
                box-sizing:border-box;
            }

            body{
                font-family:'Poppins', sans-serif;
                background:#f5f7fb;
                color:#191970;
            }

            /* =========================
               MAIN CONTAINER
            ========================= */

            .container{
                width:90%;
                max-width:1400px;
                margin:40px auto;
            }

            .page-title{
                font-size:52px;
                font-weight:700;
                color:#191970;
                margin-bottom:10px;
            }

            .page-subtitle{
                color:#7b8da3;
                margin-bottom:40px;
                font-size:17px;
            }

            /* =========================
               FORM BOX
            ========================= */

            .publish-wrapper{
                background:white;
                border-radius:30px;
                padding:36px;

                box-shadow:
                    0 6px 24px rgba(25,25,112,0.06);

                display:flex;
                gap:34px;
                align-items:stretch;
            }

            .left-section{
                flex:2;
            }

            .right-section{
                width:310px;
            }

            /* =========================
               FORM GRID
            ========================= */

            .form-grid{
                display:grid;
                grid-template-columns:1fr 1fr;
                gap:22px;
            }

            .full-width{
                grid-column:1 / -1;
            }

            /* =========================
               FORM ELEMENTS
            ========================= */

            .form-group{
                display:flex;
                flex-direction:column;
            }

            .form-group label{
                margin-bottom:10px;
                font-size:15px;
                font-weight:600;
                color:#191970;
            }

            .form-group input,
            .form-group select,
            .form-group textarea{
                width:100%;
                border:1.5px solid #c7d9ea;
                border-radius:16px;
                padding:16px;
                font-size:15px;
                font-family:'Poppins', sans-serif;
                background:#fdfefe;
                outline:none;
                transition:0.25s ease;
            }

            .form-group textarea{
                resize:none;
                height:160px;
            }

            .form-group input:focus,
            .form-group select:focus,
            .form-group textarea:focus{
                border-color:#6ea8d7;

                box-shadow:
                    0 0 0 4px rgba(142,202,230,0.18);
            }

            /* =========================
               IMAGE BOX
            ========================= */

            .image-upload{
                border:2px dashed #b9def7;
                border-radius:28px;
                background:#fbfdff;

                min-height:520px;

                display:flex;
                flex-direction:column;
                align-items:center;
                justify-content:center;

                padding:30px;
                text-align:center;
            }

            .image-upload img{
                width:190px;
                height:190px;
                object-fit:cover;
                border-radius:18px;
                margin-bottom:18px;
                background:white;
            }

            .image-upload h3{
                font-size:22px;
                color:#191970;
                margin-bottom:10px;
            }

            .image-upload p{
                font-size:14px;
                color:#7b8da3;
                margin-bottom:24px;
                line-height:1.6;
            }

            .image-upload input[type="file"]{
                width:100%;
                border:1.5px solid #c7d9ea;
                border-radius:16px;
                padding:12px;
                background:white;
                cursor:pointer;
            }

            /* =========================
               BUTTON
            ========================= */

            .publish-btn{
                margin-top:26px;

                border:none;
                border-radius:40px;

                padding:15px 34px;

                font-size:15px;
                font-weight:600;

                color:white;
                cursor:pointer;

                background:
                    linear-gradient(
                    135deg,
                    #8ecae6,
                    #191970
                    );

                box-shadow:
                    0 5px 14px rgba(25,25,112,0.18);

                transition:0.25s ease;
            }

            .publish-btn:hover{
                transform:translateY(-2px);

                box-shadow:
                    0 8px 18px rgba(25,25,112,0.25);
            }

            /* =========================
               PET LIST
            ========================= */

            .published-title{
                margin-top:70px;
                margin-bottom:28px;

                font-size:34px;
                font-weight:700;

                color:#191970;
            }

            .pet-grid{
                display:grid;
                grid-template-columns:repeat(5, 1fr);
                gap:18px;
            }

            .pet-card{
                background:white;
                border-radius:24px;
                overflow:hidden;

                box-shadow:
                    0 6px 18px rgba(25,25,112,0.08);

                transition:0.25s ease;
            }

            .pet-card:hover{
                transform:translateY(-5px);

                box-shadow:
                    0 12px 24px rgba(25,25,112,0.14);
            }

            .pet-card img{
                width:100%;
                height:190px;
                object-fit:cover;
            }

            .pet-info{
                padding:18px;
            }

            .pet-name{
                font-size:24px;
                font-weight:700;
                color:#191970;
                margin-bottom:14px;
            }

            .pet-info p{
                font-size:13px;
                color:#445b73;
                margin-bottom:8px;
                line-height:1.5;
            }

            .pet-info strong{
                color:#191970;
            }

            .pet-buttons{
                display:flex;
                gap:10px;
                margin-top:18px;
            }

            .edit-btn,
            .delete-btn{
                flex:1;
                text-align:center;
                padding:11px;
                border-radius:30px;
                text-decoration:none;
                color:white;
                font-size:13px;
                font-weight:600;
                transition:0.25s ease;
            }

            .edit-btn{
                background:
                    linear-gradient(
                    135deg,
                    #8ecae6,
                    #191970
                    );
            }

            .delete-btn{
                background:
                    linear-gradient(
                    135deg,
                    #ff758f,
                    #d90429
                    );
            }

            .edit-btn:hover,
            .delete-btn:hover{
                transform:translateY(-2px);
            }

            /* =========================
               RESPONSIVE
            ========================= */

            @media(max-width:1200px){

                .pet-grid{
                    grid-template-columns:repeat(4, 1fr);
                }

            }

            @media(max-width:992px){

                .publish-wrapper{
                    flex-direction:column;
                }

                .right-section{
                    width:100%;
                }

                .pet-grid{
                    grid-template-columns:repeat(2, 1fr);
                }

            }

            @media(max-width:600px){

                .form-grid{
                    grid-template-columns:1fr;
                }

                .pet-grid{
                    grid-template-columns:1fr;
                }

                .page-title{
                    font-size:38px;
                }

            }

        </style>

    </head>

    <body>

        <%@ include file="../admin/navbar_admin.jsp" %>

        <div class="container">

            <!-- =========================
                 PAGE TITLE
            ========================= -->

            <h1 class="page-title">

                Adoption Admin Menu

            </h1>

            <p class="page-subtitle">

                Publish new pets for adoption and manage all existing pet listings.

            </p>

            <!-- =========================
                 PUBLISH FORM
            ========================= -->

            <form action="${pageContext.request.contextPath}/PublishPetServlet"
                  method="post"
                  enctype="multipart/form-data">

                <div class="publish-wrapper">

                    <!-- LEFT SECTION -->

                    <div class="left-section">

                        <div class="form-grid">

                            <!-- PET ID -->

                            <div class="form-group full-width">

                                <label>

                                    Pet ID

                                </label>

                                <input type="text"
                                       name="petId"
                                       required>

                            </div>

                            <!-- PET NAME -->

                            <div class="form-group">

                                <label>

                                    Pet Name

                                </label>

                                <input type="text"
                                       name="petName"
                                       required>

                            </div>

                            <!-- GENDER -->

                            <div class="form-group">

                                <label>

                                    Gender

                                </label>

                                <select name="gender">

                                    <option>

                                        Male

                                    </option>

                                    <option>

                                        Female

                                    </option>

                                </select>

                            </div>

                            <!-- BREED -->

                            <div class="form-group">

                                <label>

                                    Breed

                                </label>

                                <input type="text"
                                       name="breed">

                            </div>

                            <!-- AGE -->

                            <div class="form-group">

                                <label>

                                    Age

                                </label>

                                <input type="text"
                                       name="age">

                            </div>

                            <!-- DESCRIPTION -->

                            <div class="form-group full-width">

                                <label>

                                    Pet Description

                                </label>

                                <textarea name="description"></textarea>

                            </div>

                        </div>

                        <button type="submit"
                                class="publish-btn">

                            Publish Pet

                        </button>

                    </div>

                    <!-- RIGHT SECTION -->

                    <div class="right-section">

                        <div class="image-upload">

                            <img id="previewImage"
                                 src="${pageContext.request.contextPath}/images/upload.png"
                                 alt="Upload">

                            <h3>

                                Upload Image

                            </h3>

                            <p>

                                Upload pet image for adoption listing

                            </p>

                            <input type="file"
                                   name="image"
                                   id="imageInput"
                                   accept="image/*"
                                   required>

                        </div>

                    </div>

                </div>

            </form>

            <!-- =========================
                 PUBLISHED PETS
            ========================= -->

            <h2 class="published-title">

                Published Pets

            </h2>

            <div class="pet-grid">

                <%            if (petList != null && !petList.isEmpty()) {

                        for (Pet pet : petList) {
                %>

                <div class="pet-card">

                    <img src="<%= request.getContextPath()%>/images/<%= pet.getImage()%>"
                         alt="Pet Image">

                    <div class="pet-info">

                        <h3 class="pet-name">

                            <%= pet.getPetName()%>

                        </h3>

                        <p>

                            <strong>Pet ID:</strong>

                            <%= pet.getPetId()%>

                        </p>

                        <p>

                            <strong>Breed:</strong>

                            <%= pet.getBreed()%>

                        </p>

                        <p>

                            <strong>Age:</strong>

                            <%= pet.getAge()%>

                        </p>

                        <p>

                            <strong>Gender:</strong>

                            <%= pet.getGender()%>

                        </p>

                        <p>

                            <strong>Description:</strong>

                            <%= pet.getDescription()%>

                        </p>

                        <div class="pet-buttons">

                            <!-- EDIT -->

                            <a class="edit-btn"

                               href="<%= request.getContextPath()%>/EditPetServlet?id=<%= pet.getPetId()%>">

                                Edit

                            </a>

                            <!-- DELETE -->

                            <a class="delete-btn"

                               href="<%= request.getContextPath()%>/DeletePetServlet?id=<%= pet.getPetId()%>"

                               onclick="return confirm('Delete this pet listing permanently?');">

                                Delete

                            </a>

                        </div>

                    </div>

                </div>

                <%
                    }

                } else {
                %>

                <p>

                    No pets published yet.

                </p>

                <%
                    }
                %>

            </div>

        </div>

        <!-- =========================
             IMAGE PREVIEW SCRIPT
        ========================= -->

        <script>

            const imageInput =
                    document.getElementById(
                            "imageInput"
                            );

            const previewImage =
                    document.getElementById(
                            "previewImage"
                            );

            imageInput.addEventListener(
                    "change",
                    function (event) {

                        const file =
                                event.target.files[0];

                        if (file) {

                            previewImage.src =
                                    URL.createObjectURL(
                                            file
                                            );

                        }

                    }
            );

        </script>

    </body>

</html>