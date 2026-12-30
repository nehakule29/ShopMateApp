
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

            <h1>Profile</h1>

            <form action="update-customer" method="POST">

                <!-- Customer Name -->
                <div class="form-group">
                    <label for="customerName">Customer Name</label>
                    <input type="text"
                        id="customerName"
                        name="customerName"
						value="${customer.customerName}"  readonly>
                </div>

                <!-- Age and Mobile -->
                <div class="form-row">

                    <div class="form-group">
                        <label for="age">Age</label>
                        <input type="number"
                            id="age"
                            name="age"
                            value="${customer.age}"
                            readonly>
                    </div>

                    <div class="form-group">
                        <label for="mobile">Mobile Number</label>
                        <input type="tel"
                            id="mobile"
                            name="mobile"
							value="${customer.mobile}"
                            readonly>
                    </div>

                </div>

				<!-- Address -->
				               <div class="form-group">
				                   <label for="address">Address</label>

				                   <textarea
				                       id="address"
				                       name="address"
				                       rows="3"
				                       readonly>${customer.address}</textarea>
				               </div>


                <!-- Email -->
                <div class="form-group">
                    <label for="email">Email Address</label>
                    <input type="email"
                        id="email"
                        name="email"
						value="${customer.email}"
                        readonly>
                </div>

                <!-- Username -->
                <div class="form-group">
                    <label for="username">Username</label>
                    <input type="text"
                        id="username"
                        name="username"
						value="${customer.username}"
                        readonly>
                </div>

                <!-- Password -->
                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password"
                        id="password"
                        name="password"
						value="${customer.password}"
                        readonly>
                </div>
			
				<button type="submit" class="register-btn">
				                    Update Profile
				                </button>
            </form>

        </div>

    </div>
	<%@ include file="footer.jsp" %>

</body>
</html>
