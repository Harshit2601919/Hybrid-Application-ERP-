<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="implementors.Feedback"%>
<%@page import="model.FeedbackPojo"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Feedback Management</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
<style>
/* [Previous CSS styles remain the same until .feedback-card] */
:root {
	--dark-bg: #f3f4f6;
	--card-bg: #ffffff;
	--accent-color: #3b82f6;
	--text-primary: #111827;
	--text-secondary: #4b5563;
}

body {
	background-color: var(--dark-bg);
	color: var(--text-primary);
	font-family: 'Inter', sans-serif;
	transition: all 0.3s ease;
}

.sidebar {
	background-color: var(--card-bg);
	min-height: 100vh;
	width: 250px;
	position: fixed;
	left: 0;
	top: 0;
	padding: 1rem;
	transition: background-color 0.3s ease;
}

.main-content {
	margin-left: 250px;
	padding: 2rem;
}

.nav-link {
	color: var(--text-secondary);
	padding: 0.75rem 1rem;
	border-radius: 0.5rem;
	margin-bottom: 0.5rem;
	transition: all 0.3s ease;
}

.nav-link:hover, .nav-link.active {
	background-color: rgba(59, 130, 246, 0.1);
	color: var(--accent-color);
}

.card {
	background-color: var(--card-bg);
	border: none;
	border-radius: 1rem;
	margin-bottom: 1.5rem;
	transition: all 0.3s ease;
}

.feedback-card {
	padding: 1.5rem;
	color: rgb(15, 156, 207);
}

.feedback-filters {
	display: flex;
	gap: 1rem;
	margin-bottom: 1.5rem;
}

.filter-select {
	background-color: var(--dark-bg);
	color: var(--text-primary);
	border: 1px solid var(--text-secondary);
	border-radius: 0.5rem;
	padding: 0.5rem;
}

.feedback-table {
	width: 100%;
}

.feedback-table th, .feedback-table td {
	padding: 1rem;
	border-bottom: 1px solid rgba(156, 163, 175, 0.1);
}

.status-badge {
	padding: 0.25rem 0.75rem;
	border-radius: 1rem;
	font-size: 0.875rem;
}

.status-new {
	background-color: #10B981;
	color: white;
}

.status-pending {
	background-color: #F59E0B;
	color: white;
}

.status-resolved {
	background-color: #3B82F6;
	color: white;
}

.theme-toggle {
	position: fixed;
	top: 20px;
	right: 20px;
	z-index: 1000;
	padding: 10px;
	border-radius: 50%;
	width: 45px;
	height: 45px;
	background-color: var(--card-bg);
	border: none;
	color: var(--text-primary);
	cursor: pointer;
	transition: all 0.3s ease;
	display: flex;
	align-items: center;
	justify-content: center;
}

.action-buttons {
	display: flex;
	gap: 0.5rem;
}

.btn-action {
	padding: 0.25rem 0.5rem;
	border-radius: 0.25rem;
	font-size: 0.875rem;
}

.text-muted {
	color: rgb(53, 128, 155) !important;
}

.feedback-stats {
	display: grid;
	grid-template-columns: repeat(4, 1fr);
	gap: 1rem;
	margin-bottom: 2rem;
}

.stat-card {
	background-color: var(--card-bg);
	padding: 1.5rem;
	border-radius: 1rem;
	text-align: center;
}

.sidebar {
    display: flex;
    flex-direction: column;
    min-height: 100vh;
}

.nav-link.logout-link {
    margin-top: auto;
    color: #dc3545; /* Optional: red color to highlight logout */
}

.nav-link.logout-link:hover {
    background-color: rgba(220, 53, 69, 0.1);
}

</style>
</head>
<body>
	<!-- Sidebar -->
    <nav class="sidebar">
        <div class="mb-4">
            <h3>SDAC Mart</h3>
        </div>
        <div class="nav flex-column">
            <a href="dashboard.jsp" class="nav-link"> <i class="fas fa-home me-2"></i>Dashboard</a>
            <a href="algorithm.jsp" class="nav-link"> <i class="fas fa-chart-line me-2"></i>Algorithms</a>
            <a href="usermanagement.jsp" class="nav-link"> <i class="fas fa-shopping-cart me-2"></i>User Management</a>
            <a href="prodManagement.jsp" class="nav-link"> <i class="fas fa-th me-2"></i>Product Management</a>
            <a href="report.jsp" class="nav-link"> <i class="fas fa-laptop me-2"></i>Generate Reports</a>
            <a href="displayfeedback.jsp" class="nav-link active"> <i class="fas fa-credit-card me-2"></i>Feedbacks</a>
        </div>
        		<div class="nav flex-column mt-auto">
			<a href="login.jsp" class="nav-link logout-link"> <i
				class="fas fa-sign-out-alt me-2"></i>Logout
			</a>
		</div>
    </nav>

	<!-- Main Content -->
	<main class="main-content">
		<h4 class="mb-4">Feedback Management</h4>

		<%
		FeedbackPojo feedbackPojo = new FeedbackPojo();
		List<FeedbackPojo> feedbacki = feedbackPojo.getAllFeedbacks();
		%>


		<!-- Feedback Statistics -->
		<div class="feedback-stats">
			<div class="stat-card">
				<h3><%=feedbacki.size()%></h3>
				<p class="text-muted mb-0">Total Feedbacks</p>
			</div>

		</div>

		<div class="card feedback-card">
			<!-- Filters -->
			<div class="feedback-filters">
				<select class="filter-select">
					<option>All Ratings</option>
					<option>5 Stars</option>
					<option>4 Stars</option>
					<option>3 Stars</option>
					<option>2 Stars</option>
					<option>1 Star</option>
				</select>

			</div>

			<!-- Feedback Table -->
			<table class="feedback-table">
				<thead>
					<tr>
						<th>User</th>
						<th>Rating</th>
						<th>Feedback</th>
						<th>Date</th>
						<th>Action</th>
					</tr>
				</thead>
				<tbody>
					<%
					if (feedbacki != null && !feedbacki.isEmpty()) {
						for (FeedbackPojo feedback : feedbacki) {
					%>
					<tr>
						<td>
							<div class="d-flex align-items-center">
								<img src="https://avatar.iran.liara.run/public" alt="User"
									class="rounded-circle me-2" style="width: 32px; height: 32px;">
								<div>
									<div><%=feedback.getCustomerName()%></div>
								</div>
							</div>
						</td>
						<td>
							<div>
								<%
								for (int i = 0; i < feedback.getRatings(); i++) {
								%>
								<i class="fas fa-star text-warning"></i>
								<%
								}
								%>
							</div>
						</td>

						<td><%=feedback.getComments().split(" \\| ")[0]%></td>
						<td><%=feedback.getTimestamp()%></td>
						<td>
							<form
								action="DeleteFeedbackAdmin"
								method="post">
								<input type="hidden" value="<%=feedback.getFeedbackID()%>" name="fid">
								<input type="hidden" value="<%=feedback.getCustomerId()%>" name="cid">
								<button type="submit"
									class="btn btn-danger btn-toggle">Delete</button>
							</form>
						</td>
					</tr>
					<%
					}
					} else {
					%>
					<tr>
						<td colspan="5" class="no-feedback">No feedbacks available at
							the moment.</td>
					</tr>
					<%
					}
					%>
				</tbody>
			</table>
		</div>
	</main>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
	<script>
    const filterSelect = document.querySelector('.filter-select');
    const feedbackRows = document.querySelectorAll('.feedback-table tbody tr');

    filterSelect.addEventListener('change', () => {
        const selectedOption = filterSelect.value;

        feedbackRows.forEach(row => {
            const stars = row.querySelectorAll('.fa-star, .fa-star-half-alt');
            const filledStars = [...stars].filter(star => star.classList.contains('fas')).length;

            // Show/Hide rows based on filter
            if (selectedOption === "All Ratings" || filledStars === parseInt(selectedOption[0])) {
                row.style.display = '';
            } else {
                row.style.display = 'none';
            }
        });
    });
</script>
</body>
</html>
