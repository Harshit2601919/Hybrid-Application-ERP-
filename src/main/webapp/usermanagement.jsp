<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.sql.*"%>
<%@ page import="jdbc.GetConnection"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>User Management - SDAC Mart</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
<style>
:root {
	--dark-bg: #f3f4f6;
	--card-bg: #ffffff;
	--accent-color: #3b82f6;
	--text-primary: #111827;
	--text-secondary: #4b5563;
	--border-color: rgba(0, 0, 0, 0.1);
	--hover-bg: rgba(59, 130, 246, 0.1);
	--table-hover: rgba(0, 0, 0, 0.02);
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
	background-color: var(--hover-bg);
	color: var(--accent-color);
}

.card {
	background-color: var(--card-bg);
	border: none;
	border-radius: 1rem;
	margin-bottom: 1.5rem;
	transition: all 0.3s ease;
	overflow: hidden;
}

.card-body {
	padding: 0;
}

.table {
	color: var(--text-primary);
	margin-bottom: 0;
	transition: all 0.3s ease;
}

.table thead th {
	background-color: var(--card-bg);
	border-bottom: 1px solid var(--border-color);
	color: rgb(149, 203, 223);
	font-weight: 500;
	padding: 1rem;
	transition: all 0.3s ease;
}

.table td {
	background-color: var(--card-bg);
	border: none;
	border-bottom: 1px solid var(--border-color);
	padding: 1rem;
	color: var(--text-primary);
	transition: all 0.3s ease;
}

.table tbody tr:hover td {
	background-color: var(--table-hover);
}

.table tbody tr:last-child td {
	border-bottom: none;
}

.user-info {
	display: flex;
	align-items: center;
	gap: 1rem;
}

.user-avatar {
	width: 40px;
	height: 40px;
	border-radius: 50%;
	object-fit: cover;
}

.user-details {
	display: flex;
	flex-direction: column;
}

.user-name {
	color: var(--text-primary);
	font-weight: 500;
	margin-bottom: 0.25rem;
	transition: color 0.3s ease;
}

.user-handle {
	color: var(--text-secondary);
	font-size: 0.875rem;
	transition: color 0.3s ease;
}

.status-badge {
	padding: 0.5rem 1rem;
	border-radius: 2rem;
	font-size: 0.875rem;
	transition: all 0.3s ease;
}

.status-active {
	background-color: rgba(16, 185, 129, 0.1);
	color: #10b981;
}

[data-theme="light"] .status-active {
	background-color: rgba(16, 185, 129, 0.1);
	color: #059669;
}

.status-inactive {
	background-color: rgba(239, 68, 68, 0.1);
	color: #ef4444;
}

[data-theme="light"] .status-inactive {
	background-color: rgba(239, 68, 68, 0.1);
	color: #dc2626;
}

.btn-toggle {
	padding: 0.5rem 1rem;
	border-radius: 2rem;
	font-size: 0.875rem;
	transition: all 0.3s ease;
	border: none;
}

.btn-danger {
	background-color: rgba(239, 68, 68, 0.1);
	color: #ef4444;
}

.btn-danger:hover {
	background-color: rgba(239, 68, 68, 0.2);
	color: #ef4444;
}

.btn-success {
	background-color: rgba(16, 185, 129, 0.1);
	color: #10b981;
}

.btn-success:hover {
	background-color: rgba(16, 185, 129, 0.2);
	color: #10b981;
}

.search-box {
	background-color: var(--card-bg);
	border: 1px solid var(--border-color);
	color: var(--text-primary);
	transition: all 0.3s ease;
}

.search-box:focus {
	background-color: var(--card-bg);
	border-color: var(--accent-color);
	color: var(--text-primary);
	box-shadow: 0 0 0 2px rgba(59, 130, 246, 0.1);
}

.search-box::placeholder {
	color: var(--text-secondary);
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

.theme-toggle:hover {
	transform: scale(1.1);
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
            <a href="usermanagement.jsp" class="nav-link active"> <i class="fas fa-shopping-cart me-2"></i>User Management</a>
            <a href="prodManagement.jsp" class="nav-link"> <i class="fas fa-th me-2"></i>Product Management</a>
            <a href="report.jsp" class="nav-link"> <i class="fas fa-laptop me-2"></i>Generate Reports</a>
            <a href="displayfeedback.jsp" class="nav-link"> <i class="fas fa-credit-card me-2"></i>Feedbacks</a>
        </div>
        		<div class="nav flex-column mt-auto">
			<a href="login.jsp" class="nav-link logout-link"> <i
				class="fas fa-sign-out-alt me-2"></i>Logout
			</a>
		</div>
    </nav>

	<!-- Main Content -->
	<main class="main-content">
		<div class="container-fluid">
			<div class="row mb-4 align-items-center">
				<div class="col-md-6">
					<h4>User Management</h4>
				</div>
				
			</div>

			<div class="card">
				<div class="card-body">
					<div class="table-responsive">
						<table class="table">
							<thead>
								<tr>
									<th>User</th>
									<th>Email</th>
									<th>Role</th>
									<th>Actions</th>
								</tr>
							</thead>
							<tbody>
								<%
								Connection conn = null;
								Statement stmt = null;
								ResultSet rs = null;

								try {
									// Get connection using GetConnection utility
									conn = GetConnection.getConnection();

									// Initialize the statement object
									stmt = conn.createStatement();

									// SQL query to fetch user data with dynamic status
									String sql = "SELECT * from user where role in ('customer', 'customer deactivated');";
									rs = stmt.executeQuery(sql);

									// Generate table rows dynamically
									int count = 0;
									while (rs.next()) {
										count++;
								%>
								<tr>
									<td>
										<div class="user-info">
											<img src="https://avatar.iran.liara.run/public/boy"
												alt="Avatar" class="user-avatar">
											<div class="user-details">
												<div class="user-name"><%=rs.getString("user_name")%></div>
											</div>
										</div>
									</td>
									<td><%=rs.getString("email")%></td>
									<td><%=rs.getString("role").split(" ")[0]%></td>
									<!-- <td><span class="status-badge status-active">Active</span></td> -->
									<td>
										<form action="<%=rs.getString("role").endsWith("deactivated") ? "Activate" : "Deactivate"%>" method="post">
										<input type="hidden" value="<%=rs.getInt("user_id") %>" name="user_id">
											<button type="submit"
												class="btn btn-danger btn-toggle <%=rs.getString("role").endsWith("deactivated") ? "btn-success" : ""%>"><%=rs.getString("role").endsWith("deactivated") ? "Activate" : "Deactivate"%></button>
										</form>
									</td>
								</tr>
								<%
								}
								} catch (Exception e) {
								out.println("<tr><td colspan='5' class='text-danger'>Error: " + e.getMessage() + "</td></tr>");
								} finally {
								// Close resources
								if (rs != null)
								try {
									rs.close();
								} catch (SQLException ignore) {
								}
								if (stmt != null)
								try {
									stmt.close();
								} catch (SQLException ignore) {
								}
								if (conn != null)
								try {
									conn.close();
								} catch (SQLException ignore) {
								}
								}
								%>
							</tbody>
						</table>
					</div>
				</div>
			</div>
		</div>
	</main>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
	<script>
        // Toggle user status
        document.querySelectorAll('.btn-toggle').forEach(button => {
            button.addEventListener('click', function() {
                const row = this.closest('tr');
                const statusBadge = row.querySelector('.status-badge');
                
                if (this.classList.contains('btn-danger')) {
                    this.classList.remove('btn-danger');
                    this.classList.add('btn-success');
                    this.textContent = 'Activate';
                    statusBadge.classList.remove('status-active');
                    statusBadge.classList.add('status-inactive');
                    statusBadge.textContent = 'Inactive';
                } else {
                    this.classList.remove('btn-success');
                    this.classList.add('btn-danger');
                    this.textContent = 'Deactivate';
                    statusBadge.classList.remove('status-inactive');
                    statusBadge.classList.add('status-active');
                    statusBadge.textContent = 'Active';
                }
            });
        });
    </script>
</body>
</html>
