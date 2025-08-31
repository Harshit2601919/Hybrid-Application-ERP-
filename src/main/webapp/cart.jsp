<%@page import="model.CustomerPojo"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import="model.ProductPojo"%>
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
<title>Shopping Cart - SDAC Mart</title>
<link
	href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/css/bootstrap.min.css"
	rel="stylesheet">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css"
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
	--bg-color: #f5f6fa;
}

body {
	background-color: var(--bg-color);
	color: var(--text-color);
	font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
	padding-top: 70px;
	display: flex;
	flex-direction: column;
	min-height: 100vh;
}

.container {
	flex-grow: 1;
}

.navbar {
	background: rgba(224, 230, 236, 0.95);
	backdrop-filter: blur(10px);
	box-shadow: 0 2px 15px rgba(0, 0, 0, 0.1);
}

.cart-item {
	background: white;
	border-radius: 15px;
	padding: 1rem;
	margin-bottom: 1rem;
	box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
}

.quantity-control {
	display: flex;
	align-items: center;
	justify-content: center;
}

.quantity-control button {
	background: none;
	border: 1px solid #dee2e6;
	padding: 0.25rem 0.5rem;
}

.quantity-control input {
	width: 50px;
	text-align: center;
	border: 1px solid #dee2e6;
	margin: 0 5px;
}

.btn-primary {
	background: linear-gradient(45deg, var(--primary-color),
		var(--accent-color));
	border: none;
	border-radius: 12px;
	transition: all 0.3s ease;
}

.payment-options {
	background: white;
	border-radius: 15px;
	padding: 1.5rem;
	box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
}

.footer-spacer {
	margin-top: 4rem;
}

.cart-item {
	transition: transform 0.3s ease, box-shadow 0.3s ease;
}

/* Hover effect: scale and add shadow */
.cart-item:hover {
	transform: scale(1.03);
	box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
}

/* Add slight background highlight on hover */
.cart-item:hover {
	background-color: #f8f9fa;
}

/* Button hover effect */
.btn:hover {
	transform: translateY(-2px);
	transition: transform 0.2s ease;
}

/* Add a fade-in animation for new products */
@
keyframes fadeIn {from { opacity:0;
	transform: translateY(20px);
}

to {
	opacity: 1;
	transform: translateY(0);
}

}

/* Add a fade-out animation for removed products */
@
keyframes fadeOut {from { opacity:1;
	transform: translateY(0);
}

to {
	opacity: 0;
	transform: translateY(-20px);
}

}
.cart-item {
	animation: fadeIn 0.4s ease;
}

.removing {
	animation: fadeOut 0.4s ease;
}
</style>
<script>
	async function removeFromCart(productId) {

		let headersList = {
			"Accept" : "*/*",
			"Content-Type" : "application/x-www-form-urlencoded"
		}

		let bodyContent = "productId=" + productId;

		let response = await
		fetch("/ERP/RemoveFromCart", {
			method : "POST",
			body : bodyContent,
			headers : headersList
		});

		let data = await response.text();

		location.reload();
	}
</script>
</head>
<body>
	<%
	String cart = (String) s.getAttribute("cart");
	int cartItemsNos = cart != null ? cart.split("\n").length : 0;
	System.out.println(cart);
	%>
	<!-- Navbar -->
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

	<div class="container mt-4">
		<div class="row">
			<div class="col-lg-8">
				<div class="d-flex justify-content-between align-items-center mb-4">
					<h4>Your Cart</h4>
					<a href="products.jsp" class="btn btn-outline-secondary">Continue
						Shopping</a>
				</div>

				<div id="cartItems">
					<%
					int totalPrice = 0;

					if (cart == null || cart.trim().isEmpty()) {
					%>

					<%
					} else {
					String[] productsInCart = cart.split("\n");
					for (String product : productsInCart) {
						String[] idAndQuantity = product.split(",");
						if (idAndQuantity.length == 2) {
							String productId = idAndQuantity[0];
							String quantity = idAndQuantity[1];
							ProductPojo p = new ProductPojo().getProductDetail(Integer.parseInt(productId));
							totalPrice += p.getSellingPrice() * Integer.parseInt(quantity);
					%>
					<div class="cart-item">
						<div class="row align-items-center">
							<div class="col-6">
								<h5><%=p.getName()%></h5>
								<p class="text-muted">${item.category}</p>
							</div>
							<div class="col-3">
								<p class=""><%=quantity%></p>
							</div>
							<div class="col-2">
								<p class="price">
									$<%=Integer.parseInt(quantity) * p.getSellingPrice()%></p>
							</div>
							<div class="col-1">
								<button class="btn btn-outline-danger"
									onclick="removeFromCart(<%=p.getProductID()%>)">
									<i class="bi bi-trash"></i>
								</button>
							</div>
						</div>
					</div>
					<%
					}
					}
					}
					%>
				</div>
			</div>

			<div class="col-lg-4">
				<div class="payment-options">
					<h5 class="mb-4">Order Summary</h5>
					<div class="d-flex justify-content-between mb-2">
						<span>Subtotal</span> <span id="subtotal">$<%=totalPrice%></span>
					</div>

					<div class="d-flex justify-content-between mb-3 fw-bold">
						<span>Total</span> <span id="total">$<%=totalPrice%></span>
					</div>

					<button id="proceedToPayment" class="btn btn-primary w-100 mb-3">Proceed
						to Payment</button>
					<button id="addDetails" class="btn btn-primary w-100"
						data-bs-toggle="modal" data-bs-target="#detailsModal">Add
						Details</button>
				</div>
			</div>
		</div>
	</div>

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

	<%
	int customerId = Integer.parseInt(String.valueOf(session.getAttribute("id")));
	CustomerPojo customerPojo = new CustomerPojo();
	customerPojo.setCustomerId(customerId);
	CustomerPojo customerDetail = customerPojo.getCustomerDetails(customerPojo);
	%>

	<div class="modal fade" id="detailsModal" tabindex="-1"
		aria-labelledby="detailsModalLabel" aria-hidden="true">
		<div class="modal-dialog">
			<div class="modal-content">
				<form id="detailsForm" action="EditDetails" method="post">
					<div class="modal-header  text-white">
						<h5 class="modal-title" id="detailsModalLabel">Add Your
							Details</h5>
						<button type="button" class="btn-close" data-bs-dismiss="modal"
							aria-label="Close"></button>
					</div>
					<div class="modal-body">
						<div class="mb-3">
							<label for="name" class="form-label">Name</label> <input
								type="text" class="form-control" id="name" name="name"
								value="<%=customerDetail.getName()%>"
								placeholder="Enter your name">
						</div>
						<div class="mb-3">
							<label for="phone" class="form-label">Phone Number</label> <input
								type="tel" class="form-control" id="phone" name="phone"
								value="<%=customerDetail.getPhoneNumber()%>"
								placeholder="Enter your phone number">
						</div>
						<div class="mb-3">
							<label for="email" class="form-label">Email</label> <input
								type="email" class="form-control" id="email" name="email"
								value="<%=customerDetail.getEmail()%>"
								placeholder="Enter your email">
						</div>
						<div class="mb-3">
							<label for="address" class="form-label">Address</label>
							<textarea name="address" class="form-control" id="address"
								rows="3" placeholder="Enter your address"><%=customerDetail.getAddress()%></textarea>
						</div>
					</div>
					<div class="modal-footer">
						<button type="button" class="btn btn-secondary"
							data-bs-dismiss="modal">Close</button>
						<button type="submit" class="btn btn-primary">Save
							Details</button>
					</div>
				</form>
			</div>
		</div>
	</div>

	<div class="modal fade" id="paymentModal" tabindex="-1"
		aria-labelledby="paymentModalLabel" aria-hidden="true">
		<div class="modal-dialog modal-dialog-centered">
			<div class="modal-content">
				<div class="modal-header bg-primary text-white">
					<h5 class="modal-title" id="paymentModalLabel">Choose Your
						Payment Method</h5>
					<button type="button" class="btn-close btn-close-white"
						data-bs-dismiss="modal" aria-label="Close"></button>
				</div>
				<form method="post" action="PurchaseProduct">
					<div class="modal-body">
						<p class="text-muted mb-4">Select your preferred payment
							method below to complete the purchase.</p>
						<div class="d-flex flex-column gap-3">
							<div class="form-check border rounded p-3">
								<input class="form-check-input" type="radio"
									name="paymentMethod" id="creditCard" value="Credit Card"
									checked> <label class="form-check-label"
									for="creditCard"> <i
									class="bi bi-credit-card me-2 text-primary"></i> Credit Card
								</label>
							</div>
							<div class="form-check border rounded p-3">
								<input class="form-check-input" type="radio"
									name="paymentMethod" id="paypal" value="PayPal"> <label
									class="form-check-label" for="paypal"> <i
									class="bi bi-paypal me-2 text-primary"></i> PayPal
								</label>
							</div>
							<div class="form-check border rounded p-3">
								<input class="form-check-input" type="radio"
									name="paymentMethod" id="bankTransfer" value="Bank Transfer">
								<label class="form-check-label" for="bankTransfer"> <i
									class="bi bi-bank me-2 text-primary"></i> Bank Transfer
								</label>
							</div>
						</div>
					</div>
					<div class="modal-footer justify-content-between">
						<button type="button" class="btn btn-outline-secondary"
							data-bs-dismiss="modal">Cancel</button>
						<button type="submit" class="btn btn-primary">Confirm
							Payment</button>
					</div>
				</form>
			</div>
		</div>
	</div>

	<script>document.getElementById('proceedToPayment').addEventListener('click', function () {
    const paymentModal = new bootstrap.Modal(document.getElementById('paymentModal'));
    paymentModal.show();
});

function confirmPayment() {
    const selectedPaymentMethod = document.querySelector('input[name="paymentMethod"]:checked').value;
    alert(`You have selected: ${selectedPaymentMethod} as your payment method.`);
    const paymentModal = bootstrap.Modal.getInstance(document.getElementById('paymentModal'));
    paymentModal.hide();
}
</script>
	<script
		src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/js/bootstrap.bundle.min.js"></script>


</body>
</html>

