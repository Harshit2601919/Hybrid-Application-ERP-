<%@page import="java.util.Arrays"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import="model.FeedbackPojo"%>
<%@page import="model.ProductPojo"%>
<%@page import="model.CustomerPojo"%>
<%@ page import="java.sql.*, java.util.*, java.io.*" %>
<%@ page import="jdbc.GetConnection" %>

<%
HttpSession s = request.getSession(); // Do not create a new session
if (s == null || s.getAttribute("id") == null) {
	// Redirect to login.jsp if the session is null or user attribute is not set
	response.sendRedirect("login.jsp");
	return;
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Smart Watch Pro - SDAC Mart</title>
<link
	href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/css/bootstrap.min.css"
	rel="stylesheet">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css"
	rel="stylesheet">
<style>
:root {
	--primary-color: #4a90e2;
	--secondary-color: #f8f9fa;
	--accent-color: #34495e;
	--text-color: #2c3e50;
	--bg-color: #f5f7fa;
	--card-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
}

body {
	background: linear-gradient(135deg, #f5f7fa 0%, #e8ecf3 100%);
	color: var(--text-color);
	font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
	line-height: 1.6;
	padding-top: 76px;
}

.navbar {
	background: rgba(224, 230, 236, 0.95); /* Slight transparency */
	backdrop-filter: blur(10px); /* Frosted glass effect */
	box-shadow: 0 2px 15px rgba(0, 0, 0, 0.1); /* Subtle shadow */
	padding: 1rem 1.5rem; /* Spacing */
	transition: background-color 0.3s ease;
	/* Limit to background changes */
	z-index: 999;
}

.navbar-brand {
	font-weight: 700;
	color: var(--primary-color) !important;
}

.nav-link {
	color: var(--text-color) !important;
	font-weight: 500;
	transition: color 0.3s ease;
}

.nav-link:hover {
	color: var(--primary-color) !important;
}

.product-container {
	background: white;
	border-radius: 20px;
	padding: 2rem;
	margin: 2rem auto;
	box-shadow: var(--card-shadow);
}

.product-title {
	font-size: 2.5rem;
	font-weight: 700;
	color: var(--accent-color);
	margin-bottom: 1rem;
}

.product-price {
	font-size: 2rem;
	font-weight: 700;
	color: var(--primary-color);
	margin: 1rem 0;
}

.stock-status {
	display: inline-flex;
	align-items: center;
	padding: 0.5rem 1rem;
	background: #e8f5e9;
	color: #2e7d32;
	border-radius: 25px;
	font-weight: 500;
}

.stock-status::before {
	content: '';
	display: inline-block;
	width: 8px;
	height: 8px;
	border-radius: 50%;
	background-color: currentColor;
	margin-right: 8px;
}

.rating {
	color: #f1c40f;
	font-size: 1.2rem;
}

.buy-button {
	background: linear-gradient(45deg, var(--primary-color),
		var(--accent-color));
	color: white;
	border: none;
	border-radius: 12px;
	padding: 1rem 2rem;
	font-size: 1.1rem;
	font-weight: 600;
	transition: all 0.3s ease;
	width: 100%;
	margin: 1rem 0;
}

.buy-button:hover {
	transform: translateY(-2px);
	box-shadow: 0 5px 15px rgba(74, 144, 226, 0.3);
}

.feedback-section {
	background: white;
	border-radius: 20px;
	padding: 2rem;
	margin: 2rem auto;
	box-shadow: var(--card-shadow);
}

.feedback-card {
	border-bottom: 1px solid #eee;
	padding: 1.5rem 0;
	transition: all 0.3s ease;
}

.feedback-card:last-child {
	border-bottom: none;
}

.user-avatar {
	width: 50px;
	height: 50px;
	border-radius: 50%;
	background: var(--primary-color);
	color: white;
	display: flex;
	align-items: center;
	justify-content: center;
	font-weight: bold;
}

.feedback-date {
	color: #95a5a6;
	font-size: 0.9rem;
}

.feedback-metrics {
	display: flex;
	gap: 2rem;
	margin: 2rem 0;
	padding: 1.5rem;
	background: var(--bg-color);
	border-radius: 15px;
}

.metric-item {
	text-align: center;
}

.metric-value {
	font-size: 2rem;
	font-weight: bold;
	color: var(--primary-color);
}

.metric-label {
	color: #95a5a6;
	font-size: 0.9rem;
}

.write-review-btn {
	background: var(--accent-color);
	color: white;
	border: none;
	border-radius: 12px;
	padding: 1rem 2rem;
	font-weight: 600;
	transition: all 0.3s ease;
	margin: 1rem 0;
}

.write-review-btn:hover {
	background: #2c3e50;
	transform: translateY(-2px);
}
/* Styling for Quantity Counter (next to price) */
.quantity-counter {
	max-width: 150px;
	margin-left: 20px; /* Adjust the value as needed */
	max-width: 150px; /* Adjust width as needed */
}

.quantity-counter input {
	text-align: center;
	width: 60px; /* Adjust width of the input box */
	padding: 5px;
	border: 1px solid #ddd;
	border-radius: 5px;
	font-size: 1rem;
}

.quantity-counter button {
	width: 35px; /* Set width for +/- buttons */
	height: 35px; /* Set height for +/- buttons */
	display: flex;
	align-items: center;
	justify-content: center;
	padding: 0;
	font-size: 1.2rem;
}

.quantity-counter button:focus {
	outline: none;
	box-shadow: 0 0 5px var(--primary-color);
}
/* Modal styling */
.modal-content {
	background-color: #fff;
	border-radius: 8px;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
	overflow: hidden;
}

.modal-header {
	background-color: #aac9e9;
	border-bottom: 1px solid #dee2e6;
	padding: 1rem 1.5rem;
}

.modal-title {
	font-size: 1.5rem;
	font-weight: bold;
}

.btn-close {
	background: none;
	border: none;
	font-size: 1.25rem;
}

.modal-body {
	padding: 1.5rem;
}

#star-rating i {
	font-size: 1.5rem;
	color: grey;
	cursor: pointer;
}

#star-rating i.active {
	color: yellow;
}

textarea {
	resize: none;
	border-radius: 5px;
}

.modal-footer {
	padding: 1rem 1.5rem;
	border-top: 1px solid #dee2e6;
	background-color: #f8f9fa;
}

.btn-primary {
	background-color: #376b9b;
	border-color: #aac9e9;
}

.btn-primary:hover {
	background-color: #0056b3;
	border-color: #004085;
}

/* Optional: Add transition for a smoother hover effect */
.btn-primary {
	transition: background-color 0.3s ease, border-color 0.3s ease;
}

.no-spinner {
	-moz-appearance: textfield; /* Firefox */
}

.no-spinner::-webkit-inner-spin-button, .no-spinner::-webkit-outer-spin-button
	{
	-webkit-appearance: none; /* Chrome, Safari, Edge */
	margin: 0; /* Remove margin */
}
</style>
</head>
<body>
	<%
	String cart = (String) s.getAttribute("cart");
	int cartItemsNos = cart != null ? cart.split("\n").length : 0;
	%>
	<!-- Navigation Bar -->
	<nav class="navbar navbar-expand-lg navbar-light fixed-top">
		<div class="container">
			<a class="navbar-brand fw-bold" href="#">SDAC Mart</a>
			<button class="navbar-toggler" type="button"
				data-bs-toggle="collapse" data-bs-target="#navbarNav">
				<span class="navbar-toggler-icon"></span>
			</button>
			<div class="collapse navbar-collapse" id="navbarNav">
				<ul class="navbar-nav me-auto">
					<li class="nav-item"><a class="nav-link" href="products.jsp">Home</a></li>
					<li class="nav-item"><a class="nav-link" href="products.jsp">Shop</a></li>
				</ul>

				<form action="LogoutServlet" method="post">
					<ul class="navbar-nav gap-3">
						<li class="nav-item"><a href="cart.jsp"
							class="btn btn-outline-secondary position-relative"> <i
								class="bi bi-cart"></i> Cart <span
								class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger">
									<%=cartItemsNos%>
							</span>
						</a></li>
						<li class="nav-item"><button type="submit"
								class="btn btn-outline-danger position-relative">
								Logout</button></li>
					</ul>
				</form>
			</div>
		</div>
	</nav>

	<%
	int productId = Integer.parseInt(request.getParameter("id"));
	ProductPojo pojo = new ProductPojo();
	ProductPojo product = pojo.getProductDetail(productId);
	if (product != null) {
	%>
	<div class="container">
		<!-- Product Details -->
		<div class="product-container">
			<div class="row">
				<div class="col-lg-8">
					<h1 class="product-title"><%=product.getName()%></h1>
					<div class="d-flex align-items-center gap-3 mb-3">

						<span class="stock-status">In Stock: <%=product.getStock()%></span>
					</div>
					<div class="d-flex align-items-center gap-3">
						<div class="product-price">
							$<%=product.getSellingPrice()%></div>
						<div class="d-flex align-items-center quantity-counter">
							<button class="btn btn-outline-secondary" id="decrease-quantity">-</button>
							<input type="number" id="<%=product.getProductID()%>"
								class="form-control mx-2 no-spinner" value="1" min="1">
							<button class="btn btn-outline-secondary" id="increase-quantity">+</button>
						</div>
					</div>
				</div>
				<div class="col-lg-4">
					<div class="p-4 bg-light rounded-3">
						<button class="buy-button"
							onclick="addToCart('<%=product.getName()%>', <%=product.getProductID()%>)">Add
							to Cart</button>
						<div class="mt-4">
							<div class="d-flex align-items-center mb-3">
								<i class="bi bi-truck me-2"></i><span>Free shipping on
									orders over $50</span>
							</div>
							<div class="d-flex align-items-center mb-3">
								<i class="bi bi-shield-check me-2"></i> <span>1-year
									warranty included</span>
							</div>
							<div class="d-flex align-items-center">
								<i class="bi bi-arrow-counterclockwise me-2"></i> <span>30-day
									money-back guarantee</span>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
		<%
		}
		%>

		<!-- Feedback Section -->
		<div class="feedback-section">
			<div class="d-flex justify-content-between align-items-center mb-4">
				<h3>Customer Reviews</h3>
				<!-- Update the Write Review Button -->
				<button class="write-review-btn" id="add-review-btn"
					data-bs-toggle="modal" data-bs-target="#reviewModal">Write
					a Review</button>

			</div>
			<%
			FeedbackPojo feedbackPojo = new FeedbackPojo();
			List<FeedbackPojo> feedbacks = feedbackPojo.getAllFeedbacks(product.getProductID());

			if (feedbacks != null && !feedbacks.isEmpty()) {
			%>

			<!-- Feedback Metrics -->
			<div class="feedback-metrics">
				<div class="metric-item">
					<div class="metric-value"><%=feedbacks.getFirst().getRatings() %></div>
					<div class="metric-label">Average Rating</div>
				</div>
				<div class="metric-item">
					<div class="metric-value"><%=feedbacks.size()%></div>
					<div class="metric-label">Total Reviews</div>
				</div>
			</div>
			<%
			for (FeedbackPojo feedback : feedbacks) {
			%>
			<div class="feedback-card">
				<div class="d-flex gap-3">
					<div class="user-avatar">.</div>
					<div class="flex-grow-1">
						<div class="d-flex justify-content-between">
							<h5 class="mb-1"><%=feedback.getCustomerName()%></h5>
							<span class="feedback-date"><%=feedback.getTimestamp()%></span>
						</div>
						<div class="rating mb-2">
							<%
							for (int i = 0; i < feedback.getRatings(); i++) {
							%>
							<i class="bi bi-star-fill"></i>
							<%
							}
							%>
						</div>
						<p><%=feedback.getComments().split(" \\| ")[0]%></p>
						
						    <i class="bi bi-reply-all-fill"></i>
						    <%=feedback.getComments().split(" \\| ")[1]%> 
						    <form action="DeleteFeedback" method="post">

							    <input type="hidden" name="feedbackId" value="<%= feedback.getFeedbackID() %>">
							    <input type="hidden" name="productId" value="<%=product.getProductID()%>">
							   
							    
							    <span style="float: right;">
							        <button style="background-color: #dc3545; color: white; border: none; border-radius: 5px; padding: 5px 10px; font-size: 14px; cursor: pointer; transition: background-color 0.3s ease, transform 0.2s ease;" 
							        onmouseover="this.style.backgroundColor='#c82333';" 
							        onmouseout="this.style.backgroundColor='#dc3545';" 
							        onmousedown="this.style.transform='scale(0.95)';" 
							        onmouseup="this.style.transform='scale(1)';">
							            Delete
							        </button>
							    </span>
							</form>
						    
						
							
					</div>
				</div>
			</div>
			<%
			}
			}
			%>
		</div>
	</div>


	<!-- Footer Section -->
	<footer class="bg-secondary text-white py-4">
		<div class="container">
			<div class="row">
				<!-- About Section -->
				<div class="col-md-4">
					<h5>About Us</h5>
					<p>SDAC Mart is your one-stop shop for the finest products.
						From electronics to kitchenware, we bring quality to your
						doorstep.</p>
				</div>
				<!-- Links Section -->
				<div class="col-md-4">
					<h5>Quick Links</h5>
					<ul class="list-unstyled">
						<li><a href="#" class="text-white text-decoration-none">Home</a></li>
						<li><a href="#" class="text-white text-decoration-none">Shop</a></li>
						<li><a href="#" class="text-white text-decoration-none">Categories</a></li>
						<li><a href="#" class="text-white text-decoration-none">Contact
								Us</a></li>
					</ul>
				</div>
				<!-- Contact Section -->
				<div class="col-md-4">
					<h5>Contact Us</h5>
					<p>
						<i class="bi bi-telephone-fill"></i> +91-9876543210
					</p>
					<p>
						<i class="bi bi-envelope-fill"></i> support@sdacmart.com
					</p>
					<p>
						<i class="bi bi-geo-alt-fill"></i> Mumbai, India
					</p>
				</div>
			</div>
			<hr class="bg-secondary">
			<div class="text-center">
				<p class="mb-0">&copy; 2025 SDAC Mart. All rights reserved.</p>
			</div>
		</div>
	</footer>
	<!-- Review Modal -->

	<div class="modal fade" id="reviewModal" tabindex="-1"
		aria-labelledby="reviewModalLabel" aria-hidden="true">
		<div class="modal-dialog">
			<div class="modal-content">
				<form id="review-form" action="AddFeedback" method="post">
					<div class="modal-header">
						<h5 class="modal-title" id="reviewModalLabel">Write a Review</h5>
						<button type="button" class="btn-close" data-bs-dismiss="modal"
							aria-label="Close"></button>
					</div>
					<div class="modal-body">
						<div class="mb-3">
							<div class="mb-3">
								<label for="review-rating" class="form-label">Rating</label>
								<div id="star-rating" class="d-flex gap-1">
									<i class="bi bi-star" data-value="1"></i> <i class="bi bi-star"
										data-value="2"></i> <i class="bi bi-star" data-value="3"></i>
									<i class="bi bi-star" data-value="4"></i> <i class="bi bi-star"
										data-value="5"></i>
								</div>
								<input type="hidden" name="ratings" id="review-rating" value="0">
								<input type="hidden" name="productId"
									value="<%=product.getProductID()%>">
							</div>
						</div>
						<div class="mb-3">
							<label for="review-text" class="form-label">Your Review</label>
							<textarea class="form-control" name="comments" id="review-text"
								rows="3" placeholder="Write your review here" required></textarea>
						</div>
					</div>
					<div class="modal-footer">
						<button type="button" class="btn btn-secondary"
							data-bs-dismiss="modal">Close</button>
						<button type="submit" class="btn btn-primary" id="submit-review">Submit
							Review</button>
					</div>
				</form>
			</div>
		</div>
	</div>
	<script
		src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/js/bootstrap.bundle.min.js"></script>
	<script>
        const quantityInput = document.getElementById(<%=product.getProductID()%>);
        const increaseBtn = document.getElementById('increase-quantity');
        const decreaseBtn = document.getElementById('decrease-quantity');
    
        increaseBtn.addEventListener('click', () => {
            quantityInput.value = parseInt(quantityInput.value) + 1;
        });
    
        decreaseBtn.addEventListener('click', () => {
            if (parseInt(quantityInput.value) > 1) {
                quantityInput.value = parseInt(quantityInput.value) - 1;
            }
        });

        async function addToCart(productName, productId) {
            const quantity = document.getElementById(productId).value;
            
            let headersList = {
	      		 "Accept": "*/*",
	      		 "Content-Type": "application/x-www-form-urlencoded"
      		}
            
            console.log(productId, quantity);

      		let bodyContent = "productId=" + productId + "&quantity=" + quantity;
      		
      		console.log(bodyContent)

      		let response = await fetch("/ERP/AddToCart", { 
	    		  method: "POST",
	    		  body: bodyContent,
	    		  headers: headersList
      		});

      		let data = await response.text();

			location.reload();
        }
    </script>

	<script>
        document.querySelectorAll('#star-rating i').forEach(star => {
    star.addEventListener('click', () => {
        const value = star.getAttribute('data-value');
        document.getElementById('review-rating').value = value;

        // Highlight the stars up to the selected one
        document.querySelectorAll('#star-rating i').forEach((s, index) => {
            if (index < value) {
                s.classList.add('active');
            } else {
                s.classList.remove('active');
            }
        });
    });
});
</script>


</body>
</html>