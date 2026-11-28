<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.lab.model.Pet" %>

<%
    Pet pet
            = (Pet) request.getAttribute(
                    "pet"
            );
%>

<!DOCTYPE html>
<html lang="en">

    <head>

        <meta charset="UTF-8">

        <meta name="viewport"
              content="width=device-width, initial-scale=1.0">

        <title>

            Edit Published Pet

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
            }

            /* =========================================
            MAIN CONTAINER
            ========================================= */

            .main-container{
                width:92%;
                max-width:1250px;
                margin:40px auto;
            }

            .page-title{
                font-size:38px;
                font-weight:700;
                color:#191970;
                margin-bottom:25px;
            }

            /* =========================================
            FORM BOX
            ========================================= */

            .edit-box{
                background:white;
                border-radius:28px;
                padding:35px;
                display:flex;
                gap:35px;
                box-shadow:
                    0 6px 20px rgba(25,25,112,0.08);
            }

            .left-section{
                flex:1.4;
            }

            .right-section{
                flex:0.7;
            }

            /* =========================================
            FORM
            ========================================= */

            .form-group{
                margin-bottom:22px;
            }

            .form-row{
                display:grid;
                grid-template-columns:1fr 1fr;
                gap:18px;
            }

            label{
                display:block;
                margin-bottom:8px;
                color:#191970;
                font-size:14px;
                font-weight:600;
            }

            input,
            select,
            textarea{
                width:100%;
                padding:14px 16px;
                border-radius:14px;
                border:1.8px solid #d9e6f2;
                font-size:14px;
                font-family:'Poppins', sans-serif;
                transition:0.25s ease;
                background:#fafcff;
            }

            input:focus,
            select:focus,
            textarea:focus{
                outline:none;
                border-color:#8ecae6;
                background:white;
                box-shadow:
                    0 0 0 4px rgba(142,202,230,0.18);
            }

            textarea{
                resize:none;
                min-height:150px;
            }

            /* =========================================
            IMAGE SECTION
            ========================================= */

            .image-box{
                background:#f9fcff;
                border:2px dashed #b7d8ee;
                border-radius:24px;
                min-height:100%;
                padding:25px;
                display:flex;
                flex-direction:column;
                align-items:center;
                justify-content:center;
                text-align:center;
            }

            .pet-preview{
                width:100%;
                max-width:270px;
                height:270px;
                object-fit:cover;
                border-radius:20px;
                margin-bottom:20px;
                box-shadow:
                    0 6px 16px rgba(25,25,112,0.10);
            }

            .upload-label{
                font-size:15px;
                font-weight:600;
                color:#191970;
                margin-bottom:10px;
            }

            .upload-desc{
                font-size:13px;
                color:#7b8da3;
                margin-bottom:18px;
            }

            input[type="file"]{
                background:white;
                padding:10px;
            }

            /* =========================================
            BUTTONS
            ========================================= */

            .button-group{
                display:flex;
                gap:15px;
                margin-top:10px;
            }

            .save-btn{
                border:none;
                padding:14px 32px;
                border-radius:35px;
                color:white;
                font-weight:600;
                cursor:pointer;
                font-size:14px;
                background:
                    linear-gradient(
                    135deg,
                    #8ecae6,
                    #191970
                    );

                transition:0.25s ease;
            }

            .save-btn:hover{
                transform:translateY(-2px);
                box-shadow:
                    0 8px 16px rgba(25,25,112,0.18);
            }

            .cancel-btn{
                text-decoration:none;
                padding:14px 32px;
                border-radius:35px;
                font-size:14px;
                font-weight:600;
                color:white;
                background:
                    linear-gradient(
                    135deg,
                    #ff758f,
                    #d90429
                    );

                transition:0.25s ease;
            }

            .cancel-btn:hover{
                transform:translateY(-2px);
                box-shadow:
                    0 8px 16px rgba(217,4,41,0.18);
            }

            /* =========================================
            RESPONSIVE
            ========================================= */

            @media(max-width:950px){

                .edit-box{
                    flex-direction:column;
                }

                .form-row{
                    grid-template-columns:1fr;
                }

            }

        </style>

    </head>

    <body>

        <%@ include file="../admin/navbar_admin.jsp" %>

        <div class="main-container">

            <h1 class="page-title">

                Edit Published Pet

            </h1>

            <% if (pet != null) {%>

            <form action="${pageContext.request.contextPath}/UpdatePetServlet"
                  method="post"
                  enctype="multipart/form-data">

                <div class="edit-box">

                    <!-- =========================================
                    LEFT
                    ========================================= -->

                    <div class="left-section">

                        <input type="hidden"
                               name="petId"
                               value="<%= pet.getPetId()%>">

                        <div class="form-group">

                            <label>Pet Name</label>

                            <input type="text"
                                   name="petName"
                                   value="<%= pet.getPetName()%>"
                                   required>

                        </div>

                        <div class="form-row">

                            <div class="form-group">

                                <label>Gender</label>

                                <select name="gender">

                                    <option value="Male"
                                            <%= "Male".equalsIgnoreCase(
                                                    pet.getGender())
                                                    ? "selected"
                                                    : ""%>>

                                        Male

                                    </option>

                                    <option value="Female"
                                            <%= "Female".equalsIgnoreCase(
                                                    pet.getGender())
                                                    ? "selected"
                                                    : ""%>>

                                        Female

                                    </option>

                                </select>

                            </div>

                            <div class="form-group">

                                <label>Age</label>

                                <input type="text"
                                       name="age"
                                       value="<%= pet.getAge()%>">

                            </div>

                        </div>

                        <div class="form-group">

                            <label>Breed</label>

                            <input type="text"
                                   name="breed"
                                   value="<%= pet.getBreed()%>">

                        </div>

                        <div class="form-group">

                            <label>Pet Description</label>

                            <textarea name="description"><%= pet.getDescription()%></textarea>

                        </div>

                        <div class="button-group">

                            <button type="submit"
                                    class="save-btn">

                                Save Changes

                            </button>

                            <a href="${pageContext.request.contextPath}/jsp/adoption/publishPet.jsp"
                               class="cancel-btn">

                                Cancel

                            </a>

                        </div>

                    </div>

                    <!-- =========================================
                    RIGHT
                    ========================================= -->

                    <div class="right-section">

                        <div class="image-box">

                            <%
                                if (pet.getImage() != null
                                        && !pet.getImage().isEmpty()) {
                            %>

                            <img src="<%= request.getContextPath()%>/images/<%= pet.getImage()%>"
                                 class="pet-preview"
                                 alt="Pet Image">

                            <%
                                }
                            %>

                            <div class="upload-label">

                                Update Pet Image

                            </div>

                            <div class="upload-desc">

                                Upload a new image to replace the current one

                            </div>

                            <input type="file"
                                   name="image">

                        </div>

                    </div>

                </div>

            </form>

            <% }%>

        </div>

        <%@ include file="../admin/footer_admin.jsp" %>

    </body>

</html>