
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ShopMate | Login</title>

<link rel="stylesheet"
    href="css/style.css">


</head>

<body>

    <%@ include file="header.jsp" %>
	<h3 class="success-msg">${msg}</h3>
    <div class="login-container">

        <div class="login-card">

            <h1>Welcome Back!</h1>
            <p class="subtitle">Login ShopMate account</p>

            <form action="/verify-login"
                method="post">

                <div class="form-group">
                    <label for="username">Username</label>
                    <input type="text"
                        id="username"
                        name="username"
                        placeholder="Enter your username"
                        required>
                </div>

                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password"
                        id="password"
                        name="password"
                        placeholder="Enter your password"
                        required>
                </div>


                <button type="submit" class="login-btn">
                    Login
                </button>

            </form>

            <div class="register-link">
                Don't have an account?
                <a href="/register">
                    Create Account
                </a>
            </div>

        </div>

    </div>
	<%@ include file="footer.jsp" %>


</body>
</html>
