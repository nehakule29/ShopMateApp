
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ShopMate | Register</title>

<link rel="stylesheet"
    href="css/style.css">

<link rel="stylesheet"
    href="css/register.css">

</head>

<body>

    <%@ include file="header.jsp" %>
	<h3 class="success-msg">${msg}</h3>

    <div class="register-container">

        <div class="register-card">

            <h1>Create Account</h1>

            <form action="/register-customer"
                method="post">

                <!-- Customer Name -->
                <div class="form-group">
                    <label for="customerName">Customer Name</label>
                    <input type="text"
                        id="customerName"
                        name="customerName"
                        placeholder="Enter your full name"
                        required>
                </div>

                <!-- Age and Mobile -->
                <div class="form-row">

                    <div class="form-group">
                        <label for="age">Age</label>
                        <input type="number"
                            id="age"
                            name="age"
                            placeholder="Your age"
                            min="18"
                            max="120"
                            required>
                    </div>

                    <div class="form-group">
                        <label for="mobile">Mobile Number</label>
                        <input type="tel"
                            id="mobile"
                            name="mobile"
                            placeholder="10-digit mobile"
                            pattern="[0-9]{10}"
                            maxlength="10"
                            required>
                    </div>

                </div>

                <!-- Address -->
                <div class="form-group">
                    <label for="address">Address</label>
                    <textarea
                        id="address"
                        name="address"
                        placeholder="Enter your complete address"
                        rows="3"
                        required></textarea>
                </div>

                <!-- Email -->
                <div class="form-group">
                    <label for="email">Email Address</label>
                    <input type="email"
                        id="email"
                        name="email"
                        placeholder="example@gmail.com"
                        required>
                </div>

                <!-- Username -->
                <div class="form-group">
                    <label for="username">Username</label>
                    <input type="text"
                        id="username"
                        name="username"
                        placeholder="Create a username"
                        required>
                </div>

                <!-- Password -->
                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password"
                        id="password"
                        name="password"
                        placeholder="Create a password"
                        minlength="8"
                        required>
                </div>

                <!-- Submit Button -->
                <button type="submit" class="register-btn">
                    Create Account
                </button>

            </form>

            <div class="login-link">
                Already have an account?
                <a href="${pageContext.request.contextPath}/login">
                    Login Here
                </a>
            </div>

        </div>

    </div>
	<%@ include file="footer.jsp" %>

</body>
</html>
