<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Login Page</title>
<link
	href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/css/bootstrap.min.css"
	rel="stylesheet">
<style>
@
keyframes float { 0% {
	transform: translateY(0px);
}

50
%
{
transform
:
translateY(
-20px
);
}
100
%
{
transform
:
translateY(
0px
);
}
}
@
keyframes slide-up { 0% {
	transform: translateY(20px);
	opacity: 0;
}

100
%
{
transform
:
translateY(
0
);
opacity
:
1;
}
}
body {
	background: linear-gradient(135deg, #b3c1d0 0%, #edf2f7 100%);
	min-height: 100vh;
	font-family: system-ui, -apple-system, "Segoe UI", Roboto, sans-serif;
}

.main-container {
	background: white;
	border-radius: 40px;
	box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.08);
	overflow: hidden;
	position: relative;
}

.conntainer {
	max-width: 900px !important;
}

.illustration-section {
	background: linear-gradient(135deg, #80bfcf 0%, #6dd5ed 100%);
	padding: 3rem;
	display: flex;
	flex-direction: column;
	justify-content: center;
	align-items: center;
	color: white;
	position: relative;
	overflow: hidden;
	min-height: 780px;
}

.form-container {
	padding: 3.5rem;
	position: relative;
}

.btn-primary {
	background: linear-gradient(135deg, #337584 0%, #4c99aa 100%);
	border: none;
	padding: 15px 0;
	border-radius: 16px;
	font-weight: 600;
	letter-spacing: 0.5px;
	transition: all 0.3s ease;
}

.btn-primary:hover {
	transform: translateY(-2px);
	box-shadow: 0 8px 20px -6px rgba(33, 147, 176, 0.4);
}

.form-control {
	padding: 15px;
	border-radius: 16px;
	border: 2px solid #edf2f7;
	background: white;
	transition: all 0.3s ease;
	font-size: 0.95rem;
}

.form-control:focus {
	border-color: #3b97ae3c;
	box-shadow: 0 0 0 4px rgba(33, 147, 176, 0.1);
}

.auth-switch {
	display: flex;
	justify-content: center;
	margin-bottom: 2.5rem;
	position: relative;
	gap: 2rem;
}

.auth-switch-button {
	background: none;
	border: none;
	padding: 10px 20px;
	font-weight: 600;
	color: #64748b;
	position: relative;
	transition: all 0.3s ease;
	cursor: pointer;
}

.auth-switch-button.active {
	color: #2193b0;
}

.auth-switch-button::after {
	content: '';
	position: absolute;
	bottom: -5px;
	left: 0;
	width: 100%;
	height: 3px;
	background: #5cc5df;
	border-radius: 3px;
	transform: scaleX(0);
	transition: transform 0.3s ease;
	transform-origin: center;
}

.auth-switch-button.active::after {
	transform: scaleX(1);
}

.form-section {
	transition: all 0.5s ease;
	opacity: 0;
	transform: translateY(20px);
	position: absolute;
	width: 100%;
	pointer-events: none;
}

.form-section.active {
	opacity: 1;
	transform: translateY(0);
	position: relative;
	pointer-events: all;
	animation: slide-up 0.5s ease forwards;
}

.welcome-text {
	font-size: 2.2rem;
	font-weight: 700;
	background: linear-gradient(135deg, #94d0df 0%, #add3dc 100%);
	-webkit-background-clip: text;
	-webkit-text-fill-color: transparent;
	margin-bottom: 0.5rem;
}

.form-floating {
	margin-bottom: 1.25rem;
}

.form-check-label {
	color: #4a5568;
}

.shape {
	position: absolute;
	background: rgba(255, 255, 255, 0.1);
	border-radius: 50%;
	animation: float 8s ease-in-out infinite;
}

.shape-1 {
	width: 120px;
	height: 120px;
	top: 10%;
	left: 20%;
	animation-delay: 0s;
}

.shape-2 {
	width: 180px;
	height: 180px;
	bottom: 20%;
	right: 10%;
	animation-delay: -2s;
}

.shape-3 {
	width: 90px;
	height: 90px;
	bottom: 30%;
	left: 30%;
	animation-delay: -4s;
}

.illustration-text {
	text-align: center;
}

.illustration-text h2 {
	font-size: 2.5rem;
	font-weight: 700;
	margin-bottom: 1rem;
}

.illustration-text p {
	font-size: 1.2rem;
	opacity: 0.9;
	max-width: 80%;
	margin: 0 auto;
}
</style>
</head>
<body>
	<div class="container-sm py-5" style="max-width: 900px;">
		<div class="row justify-content-center">
			<div class="col-12">
				<div class="main-container">
					<div class="row g-0">
						<div class="col-md-6">
							<div class="illustration-section">
								<div class="shape shape-1"></div>
								<div class="shape shape-2"></div>
								<div class="shape shape-3"></div>
								<div class="illustration-text">
									<h2>Welcome to SDAC Mart</h2>
									<p>Please log in to continue.</p>
								</div>
							</div>
						</div>
						<div class="col-md-6">
							<div class="form-container">
								<div class="auth-switch">
									<button type="button" class="auth-switch-button active"
										onclick="toggleForm('login')">Login</button>
									<button type="button" class="auth-switch-button"
										onclick="toggleForm('register')">Register here</button>
								</div>

								<div class="form-section active" id="loginForm">
									<h3 class="welcome-text">Welcome back!</h3>
									<p class="text-muted mb-4">Please enter your details to
										sign in</p>

									<form action="LoginServlet" method="post">
										<div class="form-floating mb-3">
											<input type="email" name="email" class="form-control"
												id="loginEmail" placeholder="name@example.com"> <label
												for="loginEmail">Email address</label>
										</div>
										<div class="form-floating mb-3">
											<input type="password" name="password" class="form-control"
												id="loginPassword" placeholder="Password"> <label
												for="loginPassword">Password</label>
										</div>
										<div class="mb-3">
											<div>
												<div class="form-check form-check-inline">
													<input class="form-check-input" type="radio" name="role"
														id="userRole" value="customer" checked> <label
														class="form-check-label" for="userRole">User</label>
												</div>
												<div class="form-check form-check-inline">
													<input class="form-check-input" type="radio" name="role"
														id="adminRole" value="admin"> <label
														class="form-check-label" for="adminRole">Admin</label>
												</div>
											</div>
										</div>
										<button type="submit" class="btn btn-primary w-100">Login</button>
										<div class="text-center mt-4">
											<span class="text-muted">Don't have an account?</span> <a
												href="#" class="forgot-link ms-1"
												onclick="toggleForm('register')">Register here</a>
										</div>
									</form>
								</div>

								<div class="form-section" id="registerForm">

									<p class="text-muted mb-4">Start your journey with us today</p>

									<form action="RegisterServlet" method="post">
										<div class="form-floating mb-3">
											<input type="text" name="name" class="form-control" id="registerName"
												placeholder="Full Name"> <label for="registerName">Full
												Name</label>
										</div>
										<div class="form-floating mb-3">
											<input type="email" name="email" class="form-control" id="registerEmail"
												placeholder="name@example.com"> <label
												for="registerEmail">Email address</label>
										</div>
										<div class="form-floating mb-3">
											<input type="password" name="password" class="form-control"
												id="registerPassword" placeholder="Password"> <label
												for="registerPassword">Password</label>
										</div>
										<div class="form-floating mb-4">
											<input type="password" name="cpassword" class="form-control"
												id="confirmPassword" placeholder="Confirm Password">
											<label for="confirmPassword">Confirm Password</label>
										</div>
										<div class="form-check mb-4">
											<input type="checkbox" class="form-check-input"
												id="termsCheck"> <label class="form-check-label"
												for="termsCheck"> I agree to the Terms & Conditions
											</label>
										</div>
										<button type="submit" class="btn btn-primary w-100">Register</button>

										<div class="text-center mt-4">
											<span class="text-muted">Already have an account?</span> <a
												href="#" class="forgot-link ms-1"
												onclick="toggleForm('login')">Login here</a>
										</div>
									</form>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>

	<script>
		function toggleForm(form) {
			const loginForm = document.getElementById('loginForm');
			const registerForm = document.getElementById('registerForm');
			const buttons = document.querySelectorAll('.auth-switch-button');

			if (form === 'register') {
				registerForm.classList.add('active');
				loginForm.classList.remove('active');
				buttons[1].classList.add('active');
				buttons[0].classList.remove('active');
			} else {
				loginForm.classList.add('active');
				registerForm.classList.remove('active');
				buttons[0].classList.add('active');
				buttons[1].classList.remove('active');
			}
		}
	</script>
</body>
</html>

