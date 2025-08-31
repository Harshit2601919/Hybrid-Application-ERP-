<%@ page import="model.ProductPojo"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Product</title>
    <link href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .form-container {
            background-color: #f8f9fa;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        .form-group label {
            font-weight: bold;
            margin-bottom: 0.5rem;
        }
    </style>
</head>
<body>
    <div class="container mt-4">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="form-container">
                    <h1 class="text-center mb-4">Edit Product</h1>
                    
                    <%
                    // Get product from request attribute
                     int  productId =Integer.parseInt((String) request.getParameter("productId"));
                    ProductPojo product=new ProductPojo().getProductDetail(productId); 
                    if(product != null) {
                    %>
                    
                    <form action="ProdManage" method="post" class="needs-validation" novalidate>
                        <input type="hidden" name="action" value="update"/>
                        <input type="hidden" name="productId" value="<%= product.getProductID() %>"/>
                        
                        <div class="form-group">
                            <label for="name">Product Name:</label>
                            <input type="text" 
                                   id="name" 
                                   name="name" 
                                   value="<%= product.getName() %>" 
                                   class="form-control" 
                                   required/>
                        </div>

                        <div class="form-group">
                            <label for="category">Category:</label>
                            <input type="text" 
                                   id="category" 
                                   name="category" 
                                   value="<%= product.getCategory() %>" 
                                   class="form-control" 
                                   required/>
                        </div>

                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="cost">Cost (₹):</label>
                                    <input type="number" 
                                           id="cost" 
                                           name="cost" 
                                           step="0.01" 
                                           value="<%= product.getCost() %>" 
                                           class="form-control" 
                                           required/>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="sellingPrice">Selling Price (₹):</label>
                                    <input type="number" 
                                           id="sellingPrice" 
                                           name="sellingPrice" 
                                           step="0.01" 
                                           value="<%= product.getSellingPrice() %>" 
                                           class="form-control" 
                                           required/>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="stock">Stock:</label>
                                    <input type="number" 
                                           id="stock" 
                                           name="stock" 
                                           value="<%= product.getStock() %>" 
                                           class="form-control" 
                                           required/>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="reorderLevel">Reorder Level:</label>
                                    <input type="number" 
                                           id="reorderLevel" 
                                           name="reorderLevel" 
                                           value="<%= product.getReorderLevel() %>" 
                                           class="form-control" 
                                           required/>
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label for="salesData">Sales Data:</label>
                            <input type="text" 
                                   id="salesData" 
                                   name="salesData" 
                                   value="<%= product.getSalesData() %>" 
                                   class="form-control" 
                                   required/>
                        </div>

                        <div class="form-group">
                            <label for="supplierInfo">Supplier Information:</label>
                            <input type="text" 
                                   id="supplierInfo" 
                                   name="supplierInfo" 
                                   value="<%= product.getSupplierInfo() %>" 
                                   class="form-control" 
                                   required/>
                        </div>

                        <div class="form-group">
                            <label for="expiryDate">Expiry Date:</label>
                            <input type="date" 
                                   id="expiryDate" 
                                   name="expiryDate" 
                                   value="<%= product.getExpiryDate() != null ? product.getExpiryDate().toString() : "" %>" 
                                   class="form-control" 
                                   required/>
                        </div>

                        <div class="form-group text-center mt-4">
                            <button type="submit" class="btn btn-primary btn-lg px-5">Update Product</button>
                            <a href="prodManagement.jsp" class="btn btn-secondary btn-lg px-5 ml-2">Cancel</a>
                        </div>
                    </form>
                    
                    <% } else { %>
                        <div class="alert alert-danger text-center">
                            <h4 class="alert-heading">Product Not Found!</h4>
                            <p>The product you're trying to edit could not be found.</p>
                            <hr>
                            <a href="prodManagement.jsp" class="btn btn-primary">Return to Product List</a>
                        </div>
                    <% } %>
                </div>
            </div>
        </div>
    </div>

    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.3/dist/umd/popper.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
    
    <script>
    // Form validation script
    (function() {
        'use strict';
        window.addEventListener('load', function() {
            var forms = document.getElementsByClassName('needs-validation');
            var validation = Array.prototype.filter.call(forms, function(form) {
                form.addEventListener('submit', function(event) {
                    if (form.checkValidity() === false) {
                        event.preventDefault();
                        event.stopPropagation();
                    }
                    form.classList.add('was-validated');
                }, false);
            });
        }, false);
    })();
    </script>
</body>
</html>