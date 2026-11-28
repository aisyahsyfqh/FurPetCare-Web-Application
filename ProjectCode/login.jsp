<%-- 
    Document   : login
    Created on : 8 Jun 2026, 10:44:00 pm
    Author     : user
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Login - FurPetCare System</title>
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

            .login-card {
                display: flex;
                width: 1000px;
                height: 550px;
                background-color: #ffffff;
                border-radius: 20px;
                box-shadow: 0 12px 40px rgba(11, 26, 74, 0.08);
                overflow: hidden;
            }

            .login-section {
                flex: 1.1;
                background-color: #ffffff;
                display: flex;
                flex-direction: column;
                justify-content: center;
                padding: 0 65px;
                box-sizing: border-box;
            }

            .login-title-wrapper {
                margin-bottom: 35px;
            }

            .login-title {
                font-size: 1.8em;
                color: #0b1a4a;
                font-weight: 700;
                margin: 0;
                letter-spacing: 0.5px;
            }

            .login-title-underline {
                border-bottom: 3px solid #3b52a2;
                width: 60px;
                margin-top: 8px;
            }

            .input-group {
                background-color: #f0f5fa;
                width: 100%;
                height: 52px;
                margin-bottom: 20px;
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
                -webkit-appearance: none;
            }

            .forgot-password {
                text-align: right;
                width: 100%;
                margin-bottom: 30px;
            }

            .forgot-password a {
                text-decoration: none;
                color: #3b52a2;
                font-size: 0.9em;
                font-weight: 600;
            }

            .forgot-password a:hover {
                text-decoration: underline;
            }

            .login-button {
                background-color: #0b1a4a;
                color: #ffffff;
                border: none;
                height: 52px;
                width: 160px;
                border-radius: 12px;
                font-size: 1em;
                font-weight: 700;
                cursor: pointer;
                box-shadow: 0 5px 15px rgba(11, 26, 74, 0.2);
                transition: all 0.25s ease;
            }

            .login-button:hover {
                background-color: #162a6b;
                transform: translateY(-1px);
                box-shadow: 0 7px 20px rgba(11, 26, 74, 0.3);
            }

            .sign-up-section {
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

            .sign-up-text {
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

            .discover-features-text {
                font-size: 0.95em;
                opacity: 0.85;
                line-height: 1.6;
                margin: 0 0 35px 0;
                max-width: 280px;
            }

            .sign-up-button {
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
                -webkit-backdrop-filter: blur(10px);
                transition: all 0.25s ease;
            }

            .sign-up-button:hover {
                background-color: #ffffff;
                color: #3e58b9;
                box-shadow: 0 5px 15px rgba(13, 22, 92, 0.2);
            }

            .error-message {
                background-color: #fff2f2;
                border: 1px solid #ffcfcf;
                color: #d32f2f;
                padding: 12px 16px;
                border-radius: 8px;
                font-size: 0.9em;
                margin-bottom: 20px;
                width: 100%;
                box-sizing: border-box;
                font-weight: 500;
            }
        </style>
    </head>
    <body>

        <div class="header-bar">
            <div class="brand-logo-text">FurPetCare</div>
        </div>

        <div class="main-content">
            <div class="login-card">

                <div class="login-section">
                    <div class="login-title-wrapper">
                        <h1 class="login-title">LOGIN TO YOUR ACCOUNT</h1>
                        <div class="login-title-underline"></div>
                    </div>

                    <% if (request.getAttribute("errorMessage") != null) {%>
                    <div class="error-message">
                        <%= request.getAttribute("errorMessage")%>
                    </div>
                    <% }%>

                    <form action="${pageContext.request.contextPath}/LoginServlet"
                          method="post">
                        <div class="input-group">
                            <input type="text" id="username" name="username" placeholder="e-mel/user id" required>
                        </div>
                        <div class="input-group">
                            <input type="password" id="password" name="password" placeholder="password" required>
                        </div>

                        <div class="input-group">
                            <select id="role" name="role">
                                <option value="user">User</option>
                                <option value="admin">Admin</option>
                            </select>
                        </div>

                        <button type="submit" class="login-button">login</button>
                    </form>
                </div>

                <div class="sign-up-section">
                    <p class="sign-up-text">WELCOME TO</p>
                    <h1 class="furpetcare-title">FURPETCARE</h1>
                    <p class="system-title">SYSTEM</p>
                    <p class="account-question">don't have an account ?</p>
                    <p class="discover-features-text">sign up and discover a great amount of new features</p>

                    <a href="register.jsp" class="sign-up-button" style="text-decoration: none; display: inline-block; line-height: 46px;">sign up</a>
                </div>

            </div>
        </div>

    </body>
</html>