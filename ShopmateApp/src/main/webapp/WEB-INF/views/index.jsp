
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ShopMate | Online Shopping</title>
<link rel="stylesheet" href="css/style.css">
</head>

<body>

	<jsp:include page="header.jsp"/>

<!-- Hero Section -->
<section class="hero">
        <h1>Welcome to ShopMate</h1><br/>
        <p>Discover Amazing Products at the Best Prices</p><br/>
		
        
      <!--  <div class="search-box">
            <input type="text" placeholder="Search for products...">
            <button>Search</button>
        </div>
		-->
        <a href="/login" class="shop-btn">Login</a><br/>
		<a href="/products" class="shop-btn">View Products for Free</a><br/>

</section>


<jsp:include page="footer.jsp"/>


</body>
</html>
