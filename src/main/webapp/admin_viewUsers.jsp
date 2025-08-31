<%@ page import="java.sql.*" %>
<%@ page import="jdbc.GetConnection" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - View Users</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
</head>
<body>
    <div class="container-fluid">
        <div class="row">
            <!-- Sidebar -->
            <nav class="col-md-3 col-lg-2 d-md-block bg-light sidebar py-4">
                <div class="position-sticky">
                    <ul class="nav flex-column">
                        <li class="nav-item">
                            <a class="nav-link" href="admin_dashboard.jsp">
                                <i class="fas fa-home"></i> Admin Dashboard
                            </a>
                        </li><hr>
                        <li class="nav-item">
                            <a class="nav-link active" href="admin_viewUsers.jsp">
                                <i class="fas fa-users"></i> View Users
                            </a>
                        </li><hr>
                        <li class="nav-item">
                            <a class="nav-link" href="admin_generateReport.jsp">
                                <i class="fas fa-file-alt"></i> Generate Report
                            </a>
                        </li><hr>
                        <li class="nav-item">
                            <a class="nav-link" href="admin_productManagement.jsp">
                                <i class="fas fa-box"></i> Product Management
                            </a>
                        </li><hr>
                        <li class="nav-item">
                            <a class="nav-link" href="admin_algorithmExecution.jsp">
                                <i class="fas fa-cogs"></i> Algorithm Execution
                            </a>
                        </li><hr>
                        <li class="nav-item">
                            <a class="nav-link" href="admin_comments.jsp">
                                <i class="fas fa-comments"></i> Feedback
                            </a>
                        </li>
                    </ul>
                </div>
            </nav>

            <!-- Main Content -->
            <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4 py-4">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h2>View Users</h2>
                    <div class="text-muted">18/12/24 16:32</div>
                </div>

                <div class="card mb-4">
                    <div class="card-header">
                        <h5 class="mb-0">Users List</h5>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table table-hover">
                                <thead>
                                    <tr>
                                        <th>#</th>
                                        <th>Name</th>
                                        <th>Email</th>
                                        <th>Status</th>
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
                                            String sql = "SELECT customer_id, customer_name, email, " +
                                                         "CASE WHEN loyalty_points > 100 THEN 'Activated' " +
                                                         "ELSE 'Deactivated' END AS status " +
                                                         "FROM customer";
                                            rs = stmt.executeQuery(sql);

                                            // Generate table rows dynamically
                                            int count = 0;
                                            while (rs.next()) {
                                                count++;
                                                String status = rs.getString("status");
                                    %>
                                    <tr>
                                        <td><%= count %></td>
                                        <td><%= rs.getString("customer_name") %></td>
                                        <td><%= rs.getString("email") %></td>
                                        <td><%= status %></td>
                                        <td>
                                            <button class="btn btn-success btn-sm">Activate</button>
                                            <button class="btn btn-warning btn-sm">Deactivate</button>
                                        </td>
                                    </tr>
                                    <%
                                            }
                                        } catch (Exception e) {
                                            out.println("<tr><td colspan='5' class='text-danger'>Error: " + e.getMessage() + "</td></tr>");
                                        } finally {
                                            // Close resources
                                            if (rs != null) try { rs.close(); } catch (SQLException ignore) {}
                                            if (stmt != null) try { stmt.close(); } catch (SQLException ignore) {}
                                            if (conn != null) try { conn.close(); } catch (SQLException ignore) {}
                                        }
                                    %>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </main>
        </div>
    </div>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/js/bootstrap.bundle.min.js"></script>
</body>
</html>
