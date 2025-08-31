<%@page import="java.util.List"%>
<%@page import="model.ProductPojo"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Product Management - SDAC Mart</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
     <style>
        /* Theme Variables */
        :root {
            --dark-bg: #f3f4f6;
            --card-bg: #ffffff;
            --accent-color: #3b82f6;
            --text-primary: #111827;
            --text-secondary: #4b5563;
            --border-color: rgba(0, 0, 0, 0.1);
            --hover-bg: rgba(59, 130, 246, 0.1);
        }

        /* Base Styles */
        body {
            background-color: var(--dark-bg);
            color: var(--text-primary);
            font-family: 'Inter', sans-serif;
            transition: all 0.3s ease;
        }

        /* Sidebar Styles */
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

        /* Main Content Styles */
        .main-content {
            margin-left: 250px;
            padding: 2rem;
        }

        .form-container {
            background-color: var(--card-bg);
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }

        .table {
            background-color: var(--card-bg);
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
        }

        .btn-primary {
            background-color: var(--accent-color);
            border-color: var(--accent-color);
        }

        .btn-warning {
            background-color: #ffc107;
            border-color: #ffc107;
            color: #212529;
        }

        .btn-danger {
            background-color: #dc3545;
            border-color: #dc3545;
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
            <a href="prodManagement.jsp" class="nav-link active"> <i class="fas fa-th me-2"></i>Product Management</a>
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
            <h4 class="mb-4">Product Management</h4>

            <!-- Product Add Form -->
            <div class="card mb-4">
                <div class="card-body form-container">
                    <h5 class="card-title mb-4">Add New Product</h5>
                    <form action="ProdManage" method="post">
                        <input type="hidden" name="action" value="add"/>
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Name:</label>
                                <input type="text" name="name" class="form-control" required/>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Category:</label>
                                <input type="text" name="category" class="form-control" required/>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Cost:</label>
                                <input type="number" name="cost" step="0.01" class="form-control" required/>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Selling Price:</label>
                                <input type="number" name="sellingPrice" step="0.01" class="form-control" required/>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Stock:</label>
                                <input type="number" name="stock" class="form-control" required/>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Sales Data:</label>
                                <input type="text" name="salesData" class="form-control" required/>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Reorder Level:</label>
                                <input type="number" name="reorderLevel" class="form-control" required/>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Supplier Info:</label>
                                <input type="text" name="supplierInfo" class="form-control" required/>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Expiry Date:</label>
                                <input type="date" name="expiryDate" class="form-control" required/>
                            </div>
                        </div>
                        <button type="submit" class="btn btn-primary">Add Product</button>
                    </form>
                </div>
            </div>

            <!-- Display Existing Products -->
            <div class="card">
                <div class="card-body">
                    <h5 class="card-title mb-4">Existing Products</h5>
                    
                    <!-- Search Input -->
                    <div class="mb-3">
                        <input type="text" id="searchInput" class="form-control" placeholder="Search products by name...">
                    </div>
                    
                    <div class="table-responsive">
                        <table class="table table-bordered" id="productsTable">
                            <thead>
                                <tr>
                                    <th>Product ID</th>
                                    <th>Name</th>
                                    <th>Category</th>
                                    <th>Cost</th>
                                    <th>Selling Price</th>
                                    <th>Stock</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                    ProductPojo p = new ProductPojo();
                                    List<ProductPojo> products = p.browseProduct();
                                    for(model.ProductPojo product : products) {
                                %>
                                <tr>
                                    <td><%= product.getProductID() %></td>
                                    <td><%= product.getName() %></td>
                                    <td><%= product.getCategory() %></td>
                                    <td><%= product.getCost() %></td>
                                    <td><%= product.getSellingPrice() %></td>
                                    <td><%= product.getStock() %></td>
                                    <td>
                                        <a href="ProdManage?action=edit&productId=<%= product.getProductID() %>" 
                                           class="btn btn-warning btn-sm">Edit</a>
                                        <form action="ProdManage" method="post" style="display:inline;">
                                            <input type="hidden" name="action" value="delete"/>
                                            <input type="hidden" name="productId" value="<%= product.getProductID() %>"/>
                                            <button type="submit" class="btn btn-danger btn-sm" 
                                                    onclick="return confirm('Are you sure you want to delete this product?')">
                                                Delete
                                            </button>
                                        </form>
                                    </td>
                                </tr>
                                <%
                                    }
                                %>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const searchInput = document.getElementById('searchInput');
            const productsTable = document.getElementById('productsTable');
            const tableRows = productsTable.querySelectorAll('tbody tr');

            searchInput.addEventListener('keyup', function() {
                const searchTerm = this.value.toLowerCase();

                tableRows.forEach(row => {
                    const productName = row.querySelector('td:nth-child(2)').textContent.toLowerCase();
                    
                    if (productName.includes(searchTerm)) {
                        row.style.display = '';
                    } else {
                        row.style.display = 'none';
                    }
                });
            });
        });
    </script>
</body>
</html>