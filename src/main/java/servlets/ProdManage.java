package servlets;

import interfaces.ProductService;
import model.ProductPojo;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.net.URLEncoder;

@WebServlet("/ProdManage")
public class ProdManage extends HttpServlet {
    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private ProductService productService;

    @Override
    public void init() throws ServletException {
        productService = new implementors.ProductServiceImpl();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getParameter("action");

        try {
            switch (action) {
                case "add":
                    handleAddProduct(request, response);
                    break;
                case "update":
                    handleUpdateProduct(request, response);
                    break;
                case "delete":
                    handleDeleteProduct(request, response);
                    break;
                default:
                    response.sendRedirect("prodManagement.jsp?error=invalidAction");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("prodManagement.jsp?error=true&message=" + e.getMessage());
        }
    }

    private void handleAddProduct(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            // Get adminId from session
            HttpSession session = request.getSession();
            Integer adminId = (Integer) session.getAttribute("id");
            
            
            
            // Create ProductPojo from request parameters
            ProductPojo product = new ProductPojo();
            product.setName(request.getParameter("name"));
            product.setCategory(request.getParameter("category"));
            product.setCost(Double.parseDouble(request.getParameter("cost")));
            product.setSellingPrice(Double.parseDouble(request.getParameter("sellingPrice")));
            product.setStock(Integer.parseInt(request.getParameter("stock")));
            product.setSalesData(Integer.parseInt(request.getParameter("salesData")));
            product.setReorderLevel(Integer.parseInt(request.getParameter("reorderLevel")));
            product.setSupplierInfo(request.getParameter("supplierInfo"));
            // Assuming date comes in as string in format yyyy-MM-dd
            String dateStr = request.getParameter("expiryDate");
            java.sql.Date expiryDate = java.sql.Date.valueOf(dateStr);
            product.setExpiryDate(expiryDate);
            
            boolean success = productService.addProduct(product, adminId);
            
            if (success) {
                response.sendRedirect("prodManagement.jsp");
            } else {
                request.setAttribute("error", "Failed to add product");
                request.getRequestDispatcher("dashboard.jsp").forward(request, response);
            }
            
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid number format in input");
            request.getRequestDispatcher("dashbaord.jsp").forward(request, response);
        } catch (IllegalArgumentException e) {
            request.setAttribute("error", "Invalid date format");
            request.getRequestDispatcher("addProduct.jsp").forward(request, response);
        }
    }

    private void handleUpdateProduct(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
    	HttpSession httpSession = request.getSession();
		int adminId = Integer.parseInt(String.valueOf(httpSession.getAttribute("id")));
        try {
            ProductPojo product = createProductFromRequest(request);

            if (productService.updateProduct(product,adminId)) {
                response.sendRedirect("prodManagement.jsp?success=updated");
            } else {
                response.sendRedirect("prodManagement.jsp?error=updateFailed");
            }
        } catch (ValidationException e) {
            response.sendRedirect("prodManagement.jsp?error=validationError&message=" + e.getMessage());
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("prodManagement.jsp?error=updateError&message=" + e.getMessage());
        }
    }

    private ProductPojo createProductFromRequest(HttpServletRequest request) {
		
        ProductPojo product = new ProductPojo();
        product.setName(request.getParameter("name"));
        product.setCategory(request.getParameter("category"));
        product.setCost(Double.parseDouble(request.getParameter("cost")));
        product.setSellingPrice(Double.parseDouble(request.getParameter("sellingPrice")));
        product.setStock(Integer.parseInt(request.getParameter("stock")));
        product.setSalesData(Integer.parseInt(request.getParameter("salesData")));
        product.setReorderLevel(Integer.parseInt(request.getParameter("reorderLevel")));
        product.setSupplierInfo(request.getParameter("supplierInfo"));
        

        product.setProductID(parseInteger(request.getParameter("productId"), "Product ID"));
		return product;
	}

	private void handleDeleteProduct(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
           
            int productId = parseInteger(request.getParameter("productId"), "Product ID");
            
           
            HttpSession session = request.getSession();
            Integer adminId = (Integer) session.getAttribute("id");
         
            if (adminId == null) {
                throw new ValidationException("Admin session not found. Please login again.");
            }
            
           
            if (productService.deleteProduct(productId, adminId)) {
                
                response.sendRedirect("prodManagement.jsp?success=true&message=Product+deleted+successfully");
            } else {
                
                response.sendRedirect("prodManagement.jsp?success=true&message=Product+deleted+successfully");
            }
            
        } catch (ValidationException e) {
            response.sendRedirect("prodManagement.jsp?error=true&message=" + URLEncoder.encode(e.getMessage(), "UTF-8"));
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("prodManagement.jsp?error=true&message=An+unexpected+error+occurred");
        }
    }
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getParameter("action");
        
        try {
            if ("edit".equals(action)) {
                int productId = parseInteger(request.getParameter("productId"), "Product ID");
                ProductPojo product = productService.getProductById(productId);
                request.setAttribute("product", product);
                request.getRequestDispatcher("edit_product.jsp").forward(request, response);
            } else {
                request.setAttribute("products", productService.getAllProducts());
                request.getRequestDispatcher("products.jsp").forward(request, response);
            }
        } catch (ValidationException e) {
            response.sendRedirect("prodManagement.jsp?error=validationError&message=" + e.getMessage());
        }
    }

    // Custom exception for validation errors
    private static class ValidationException extends RuntimeException {
        /**
		 * 
		 */
		private static final long serialVersionUID = 1L;

		public ValidationException(String message) {
            super(message);
        }
    }

    private Integer parseInteger(String value, String fieldName) throws ValidationException {
        try {
            if (value == null || value.trim().isEmpty()) {
                throw new ValidationException(fieldName + " cannot be empty.");
            }
            return Integer.parseInt(value.trim());
        } catch (NumberFormatException e) {
            throw new ValidationException("Invalid " + fieldName + " format: " + value);
        }
    }

    
   
   
}