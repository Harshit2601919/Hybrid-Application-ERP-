<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="model.ProductPojo"%>
<%
HttpSession s = request.getSession();
if (s == null || s.getAttribute("id") == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Products - SDAC Mart</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        :root {
            --primary-color: #4a90e2;
            --secondary-color: #f8f9fa;
            --accent-color: #34495e;
            --text-color: #2c3e50;
            --bg-color: #f5f6fa;
            --card-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
            --transition-speed: 0.3s;
        }

        body {
            background-color: var(--bg-color);
            color: var(--text-color);
            font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
            padding-top: 70px;
        }

        .navbar {
            background: rgba(224, 230, 236, 0.95);
            backdrop-filter: blur(10px);
            box-shadow: 0 2px 15px rgba(0, 0, 0, 0.1);
            padding: 1rem 1.5rem;
            transition: background-color 0.3s ease;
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

        .filter-sidebar {
            position: sticky;
            top: 90px;
            background: white;
            border-radius: 15px;
            padding: 1.5rem;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
            margin-bottom: 20px;
        }

        /* Updated Product Grid Styles */
        .product-container {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
            gap: 1.5rem;
            width: 100%;
        }

        .product-card {
            background: white;
            border-radius: 15px;
            padding: 1rem;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
            display: flex;
            flex-direction: column;
        }

        .product-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 20px 40px rgba(108, 92, 231, 0.2);
        }

        .product-card.hidden {
            display: none;
        }

        .stock-status {
            color: #28a745;
        }

        .stock-status:before {
            content: '●';
            color: #28a745;
            font-size: 1.2rem;
            margin-right: 5px;
        }

        .price {
            color: var(--primary-color);
            font-weight: 700;
            font-size: 1.4rem;
            margin: 1rem 0;
        }

        .btn-primary {
            background: linear-gradient(45deg, var(--primary-color), var(--accent-color));
            border: none;
            border-radius: 12px;
            padding: 0.8rem 1.5rem;
            font-weight: 500;
            letter-spacing: 0.5px;
            transition: all 0.3s ease;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(108, 92, 231, 0.3);
        }

        .filter-option {
            margin: 10px 0;
            cursor: pointer;
            transition: color 0.3s ease;
        }

        .filter-option:hover {
            color: var(--accent-color);
        }

        /* Footer styles remain the same */
        footer {
            margin-top: 40px;
        }
    </style>
</head>
<body>
    <%
    String cart = (String) s.getAttribute("cart");
    int cartItemsNos = cart != null ? cart.split("\n").length : 0;
    %>
    
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-light fixed-top">
        <div class="container">
            <a class="navbar-brand fw-bold" href="#">SDAC Mart</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item"><a class="nav-link" href="products.jsp">Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="products.jsp">Shop</a></li>
                </ul>

                <form action="LogoutServlet" method="post">
                    <ul class="navbar-nav gap-3">
                        <li class="nav-item">
                            <a href="cart.jsp" class="btn btn-outline-secondary position-relative">
                                <i class="bi bi-cart"></i> Cart
                                <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger">
                                    <%=cartItemsNos%>
                                </span>
                            </a>
                        </li>
                        <li class="nav-item">
                            <button type="submit" class="btn btn-outline-danger">Logout</button>
                        </li>
                    </ul>
                </form>
            </div>
        </div>
    </nav>

    <!-- Main Content -->
    <div class="container mt-4">
        <div class="row">
            <!-- Filters Sidebar -->
            <div class="col-lg-3">
                <div class="filter-sidebar">
                    <div class="d-flex justify-content-between align-items-center">
                        <h4>Filters</h4>
                        <button id="clearFilters" class="btn btn-outline-danger btn-sm">Clear All</button>
                    </div>
                    <hr>
                    <h6>Categories</h6>
                    <div class="filter-options">
                        <div class="filter-option">
                            <input type="checkbox" id="electronics"> <label for="electronics">Electronics</label>
                        </div>
                        <div class="filter-option">
                            <input type="checkbox" id="fashion"> <label for="fashion">Fashion</label>
                        </div>
                        <div class="filter-option">
                            <input type="checkbox" id="home"> <label for="home">Home & Living</label>
                        </div>
                        <div class="filter-option">
                            <input type="checkbox" id="beauty"> <label for="beauty">Beauty</label>
                        </div>
                        <div class="filter-option">
                            <input type="checkbox" id="stationery"> <label for="stationery">Stationery</label>
                        </div>
                        <div class="filter-option">
                            <input type="checkbox" id="grocery"> <label for="grocery">Grocery</label>
                        </div>
                        <div class="filter-option">
                            <input type="checkbox" id="sports"> <label for="sports">Sports</label>
                        </div>
                        <div class="filter-option">
                            <input type="checkbox" id="kitchenware"> <label for="kitchenware">Kitchenware</label>
                        </div>
                        <div class="filter-option">
                            <input type="checkbox" id="toys"> <label for="toys">Toys</label>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Products Grid -->
            <div class="col-lg-9">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h4>All Products</h4>
                </div>

                <div class="product-container">
                    <%
                    ProductPojo p = new ProductPojo();
                    List<ProductPojo> l = p.browseProduct();
                    for (ProductPojo po : l) {
                    %>
                    <div class="product-card" data-category="<%=po.getCategory()%>" 
                         onclick="location.assign('productDetail.jsp?id=<%=po.getProductID()%>')">
                        <div class="product-details">
                            <h5><%=po.getName()%></h5>
                            <div class="stock-price d-flex align-items-center">
                                <span class="stock-status text-muted">In Stock: <%=po.getStock()%></span>
                            </div>
                            <div class="price mb-3">$<%=po.getSellingPrice()%></div>
                            <button class="btn btn-primary w-100">View Product</button>
                        </div>
                    </div>
                    <% } %>
                </div>
            </div>
        </div>
    </div>

    <!-- Footer -->
    <footer class="bg-secondary text-white py-4">
        <div class="container">
            <div class="row">
                <div class="col-md-4">
                    <h5>About Us</h5>
                    <p>SDAC Mart is your one-stop shop for the finest products. From electronics to kitchenware, we bring quality to your doorstep.</p>
                </div>
                <div class="col-md-4">
                    <h5>Quick Links</h5>
                    <ul class="list-unstyled">
                        <li><a href="#" class="text-white text-decoration-none">Home</a></li>
                        <li><a href="#" class="text-white text-decoration-none">Shop</a></li>
                        <li><a href="#" class="text-white text-decoration-none">Categories</a></li>
                        <li><a href="#" class="text-white text-decoration-none">Contact Us</a></li>
                    </ul>
                </div>
                <div class="col-md-4">
                    <h5>Contact Us</h5>
                    <p><i class="bi bi-telephone-fill"></i> +91-9876543210</p>
                    <p><i class="bi bi-envelope-fill"></i> support@sdacmart.com</p>
                    <p><i class="bi bi-geo-alt-fill"></i> Mumbai, India</p>
                </div>
            </div>
            <hr class="bg-secondary">
            <div class="text-center">
                <p class="mb-0">&copy; 2025 SDAC Mart. All rights reserved.</p>
            </div>
        </div>
    </footer>

    <script>
        // Initialize when DOM is loaded
        document.addEventListener('DOMContentLoaded', function() {
            // Get all filter checkboxes and product cards
            const filterCheckboxes = document.querySelectorAll('.filter-sidebar input[type="checkbox"]');
            const productCards = document.querySelectorAll('.product-card');

            // Function to filter products
            function filterProducts() {
                const selectedCategories = Array.from(filterCheckboxes)
                    .filter(checkbox => checkbox.checked)
                    .map(checkbox => checkbox.id);

                productCards.forEach(card => {
                    const productCategory = card.getAttribute('data-category');
                    const isVisible = selectedCategories.length === 0 || selectedCategories.includes(productCategory);
                    
                    if (isVisible) {
                        card.classList.remove('hidden');
                        card.style.display = 'flex';
                    } else {
                        card.classList.add('hidden');
                        card.style.display = 'none';
                    }
                });
            }

            // Add event listeners to filter checkboxes
            filterCheckboxes.forEach(checkbox => {
                checkbox.addEventListener('change', filterProducts);
            });

            // Clear all filters
            document.getElementById('clearFilters').addEventListener('click', function() {
                filterCheckboxes.forEach(checkbox => {
                    checkbox.checked = false;
                });
                filterProducts();
            });
        });
    </script>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/js/bootstrap.bundle.min.js"></script>
</body>
</html>