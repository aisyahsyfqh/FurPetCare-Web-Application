<%-- 
    Document   : register
    Created on : 9 Jun 2026, 9:38:35 pm
    Author     : user
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Register - FurPetCare System</title>
        <style>
            body {
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                margin: 0;
                padding: 0;
                display: flex;
                flex-direction: column;
                height: 100vh;
                background-color: #f4f8fb;
            }

            .header-bar {
                height: 70px;
                background-color: #ffffff;
                display: flex;
                align-items: center;
                padding-left: 5%;
                border-bottom: 1px solid rgba(59, 82, 162, 0.1);
                box-sizing: border-box;
            }

            .brand-logo-text {
                font-size: 1.4em;
                font-weight: 700;
                color: #0b1a4a;
                letter-spacing: -0.5px;
            }

            .main-content {
                display: flex;
                flex-grow: 1;
                align-items: center;
                justify-content: center;
                padding: 20px;
            }

            .register-card {
                display: flex;
                width: 1000px;
                height: 600px;
                background-color: #ffffff;
                border-radius: 20px;
                box-shadow: 0 12px 40px rgba(11, 26, 74, 0.08);
                overflow: hidden;
            }

            .login-promo-section {
                flex: 0.9;
                background: linear-gradient(145deg, #a4c9f1 0%, #3e58b9 50%, #0d165c 100%);
                color: #ffffff;
                display: flex;
                flex-direction: column;
                align-items: center;
                justify-content: center;
                padding: 0 50px;
                box-sizing: border-box;
                text-align: center;
            }

            .promo-text {
                font-size: 1.1em;
                font-weight: 600;
                letter-spacing: 2px;
                opacity: 0.9;
                margin: 0 0 8px 0;
            }

            .furpetcare-title {
                font-size: 3.2em;
                font-weight: 800;
                margin: 0;
                letter-spacing: -1px;
            }

            .system-title {
                font-size: 1.4em;
                font-weight: 600;
                margin: 0 0 45px 0;
                opacity: 0.85;
                letter-spacing: 4px;
            }

            .account-question {
                font-size: 1.4em;
                font-weight: 400;
                margin: 0 0 12px 0;
            }

            .sign-in-prompt-text {
                font-size: 0.95em;
                opacity: 0.85;
                line-height: 1.6;
                margin: 0 0 35px 0;
                max-width: 280px;
            }

            .sign-in-button {
                background-color: rgba(255, 255, 255, 0.18);
                color: #ffffff;
                border: 1.5px solid rgba(255, 255, 255, 0.7);
                width: 150px;
                height: 46px;
                border-radius: 23px;
                font-size: 1em;
                font-weight: 700;
                cursor: pointer;
                backdrop-filter: blur(10px);
                transition: all 0.25s ease;
                text-align: center;
                line-height: 42px;
                text-decoration: none;
            }

            .sign-in-button:hover {
                background-color: #ffffff;
                color: #3e58b9;
                box-shadow: 0 5px 15px rgba(13, 22, 92, 0.2);
            }

            .register-section {
                flex: 1.1;
                background-color: #ffffff;
                display: flex;
                flex-direction: column;
                justify-content: center;
                padding: 0 65px;
                box-sizing: border-box;
            }

            .register-title-wrapper {
                margin-bottom: 30px;
            }

            .register-title {
                font-size: 1.8em;
                color: #0b1a4a;
                font-weight: 700;
                margin: 0;
                letter-spacing: 0.5px;
            }

            .register-title-underline {
                border-bottom: 3px solid #3b52a2;
                width: 60px;
                margin-top: 8px;
            }

            .input-group {
                background-color: #f0f5fa;
                width: 100%;
                height: 50px;
                margin-bottom: 18px;
                display: flex;
                align-items: center;
                padding: 0 18px;
                border: 1.5px solid transparent;
                border-radius: 12px;
                box-sizing: border-box;
                transition: all 0.25s ease;
            }

            .input-group:focus-within {
                border-color: #3b52a2;
                background-color: #ffffff;
                box-shadow: 0 0 0 4px rgba(59, 82, 162, 0.12);
            }

            .input-group img {
                width: 18px;
                height: 18px;
                margin-right: 14px;
                opacity: 0.7;
            }

            .input-group input, .input-group select {
                border: none;
                background: transparent;
                height: 100%;
                width: 100%;
                font-size: 0.95em;
                color: #0b1a4a;
                outline: none;
            }

            .input-group input::placeholder {
                color: #7a8ba3;
            }

            .input-group select {
                cursor: pointer;
                appearance: none;
            }

            .register-button {
                background-color: #0b1a4a;
                color: #ffffff;
                border: none;
                height: 52px;
                width: 180px;
                border-radius: 12px;
                font-size: 1em;
                font-weight: 700;
                cursor: pointer;
                box-shadow: 0 5px 15px rgba(11, 26, 74, 0.2);
                transition: all 0.25s ease;
                margin-top: 10px;
            }

            .register-button:hover {
                background-color: #162a6b;
                transform: translateY(-1px);
                box-shadow: 0 7px 20px rgba(11, 26, 74, 0.3);
            }

            .message-box {
                padding: 12px 16px;
                border-radius: 8px;
                font-size: 0.9em;
                margin-bottom: 20px;
                width: 100%;
                box-sizing: border-box;
                font-weight: 500;
            }
            .error-type {
                background-color: #fff2f2;
                border: 1px solid #ffcfcf;
                color: #d32f2f;
            }
            .success-type {
                background-color: #f0fdf4;
                border: 1px solid #bbf7d0;
                color: #15803d;
            }
        </style>
    </head>
    <body>

        <div class="header-bar">
            <div class="brand-logo-text">FurPetCare</div>
        </div>

        <div class="main-content">
            <div class="register-card">

                <div class="login-promo-section">
                    <p class="promo-text">ALREADY PART OF</p>
                    <h1 class="furpetcare-title">FURPETCARE</h1>
                    <p class="system-title">SYSTEM</p>
                    <p class="account-question">Have an account?</p>
                    <p class="sign-in-prompt-text">Sign in to resume managing your pets and settings immediately.</p>

                    <a href="login.jsp" class="sign-in-button">login</a>
                </div>

                <div class="register-section">
                    <div class="register-title-wrapper">
                        <h1 class="register-title">CREATE AN ACCOUNT</h1>
                        <div class="register-title-underline"></div>
                    </div>

                    <% if (request.getAttribute("errorMessage") != null) {%>
                    <div class="message-box error-type"><%= request.getAttribute("errorMessage")%></div>
                    <% } %>
                    <% if (request.getAttribute("successMessage") != null) {%>
                    <div class="message-box success-type"><%= request.getAttribute("successMessage")%></div>
                    <% }%>

                    <form action="${pageContext.request.contextPath}/RegisterServlet"
                          method="post">
                        <div class="input-group">
                            <input type="text" id="username" name="username" placeholder="Choose e-mel / user id" required>
                        </div>

                        <div class="input-group">
                            <input type="password" id="password" name="password" placeholder="Create password" required>
                        </div>

                        <div class="input-group">
                            <input type="password" id="confirmPassword" name="confirmPassword" placeholder="Confirm password" required>
                        </div>

                        <div class="input-group">
                            <select id="role" name="role">
                                <option value="user">User Account</option>
                                <option value="admin">Administrator</option>
                            </select>
                        </div>

                        <button type="submit" class="register-button">Register Account</button>
                    </form>
                </div>

            </div>
        </div>

    </body>
</html>
