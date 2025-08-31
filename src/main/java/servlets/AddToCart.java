package servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.Iterator;

/**
 * Servlet implementation class AddToCart
 */
@WebServlet("/AddToCart")
public class AddToCart extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public AddToCart() {
        super();
        // TODO Auto-generated constructor stub
    }

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		int productId = Integer.parseInt(request.getParameter("productId"));
		int quantity = Integer.parseInt(request.getParameter("quantity"));
		
		HttpSession httpSession = request.getSession();
		String cart = (String) httpSession.getAttribute("cart");
		
		if (cart == null) {
		    httpSession.setAttribute("cart", productId + "," + quantity + "\n");
		} else {
		    StringBuilder updatedCart = new StringBuilder();
		    String[] productsInCart = cart.split("\n");
		    boolean productExists = false;
		    for (String product : productsInCart) {
		        String[] idAndQuantity = product.split(",");
		        int id = Integer.parseInt(idAndQuantity[0]);
		        if (id == productId) {
		            int newQuantity = Integer.parseInt(idAndQuantity[1]) + quantity;
		            updatedCart.append(id).append(",").append(newQuantity).append("\n");
		            productExists = true;
		        } else {
		            updatedCart.append(product).append("\n");
		        }
		    }
		    if (!productExists) {
		        updatedCart.append(productId).append(",").append(quantity).append("\n");
		    }
		    httpSession.setAttribute("cart", updatedCart.toString());
		}

		String newCart = (String) httpSession.getAttribute("cart");
		
	    response.setContentType("text/plain");
	    response.setCharacterEncoding("UTF-8");

	    response.getWriter().write(newCart);
	}

}
