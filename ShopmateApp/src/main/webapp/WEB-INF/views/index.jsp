
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ShopMate | Online Shopping</title>
<link rel="stylesheet" href="css/index.css">
</head>

<body>

<!-- Navigation Bar -->
<header>
    <div class="logo">Shop<span>Mate</span></div>

    <nav>
        <a href="index.jsp">Home</a>
        <a href="#categories">Categories</a>
        <a href="#products">Products</a>
        <a href="login.jsp">Login</a>
        <a href="register.jsp">Register</a>
    </nav>

    <div class="cart">
        🛒 Cart
    </div>
</header>

<!-- Hero Section -->
<section class="hero">
    <div class="hero-content">
        <h1>Welcome to ShopMate</h1>
        <p>Your One-Stop Destination for Online Shopping</p>
        
        <div class="search-box">
            <input type="text" placeholder="Search for products...">
            <button>Search</button>
        </div>

        <a href="#products" class="shop-btn">Shop Now</a>
    </div>
</section>

<!-- Categories -->
<section class="categories" id="categories">
    <h2>Shop by Category</h2>

    <div class="category-container">
        <div class="category-card">
            <div class="category-icon">👕</div>
            <h3>Fashion</h3>
        </div>

        <div class="category-card">
            <div class="category-icon">📱</div>
            <h3>Electronics</h3>
        </div>

        <div class="category-card">
            <div class="category-icon">🏠</div>
            <h3>Home & Living</h3>
        </div>

        <div class="category-card">
            <div class="category-icon">💄</div>
            <h3>Beauty</h3>
        </div>
    </div>
</section>

<!-- Featured Products -->
<section class="products" id="products">
    <h2>Featured Products</h2>

    <div class="product-container">

        <div class="product-card">
            <div class="product-image">🎧</div>
            <h3>Wireless Headphones</h3>
            <p class="price">₹1,499</p>
            <button>Add to Cart</button>
        </div>

        <div class="product-card">
            <div class="product-image">⌚</div>
            <h3>Smart Watch</h3>
            <p class="price">₹2,499</p>
            <button>Add to Cart</button>
        </div>

        <div class="product-card">
            <div class="product-image">👟</div>
            <h3>Casual Shoes</h3>
            <p class="price">₹1,999</p>
            <button>Add to Cart</button>
        </div>

        <div class="product-card">
            <div class="product-image">🎒</div>
            <h3>Travel Backpack</h3>
            <p class="price">₹999</p>
            <button>Add to Cart</button>
        </div>

    </div>
</section>
<jsp:include page="footer.jsp"/>


</body>
</html>
