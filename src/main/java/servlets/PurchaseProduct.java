package servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.ProductPojo;

import java.io.IOException;

/**
 * Servlet implementation class PurchaseProduct
 */
@WebServlet("/PurchaseProduct")
public class PurchaseProduct extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public PurchaseProduct() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		HttpSession httpSession = request.getSession();

		int customerId = Integer.parseInt(String.valueOf(httpSession.getAttribute("id")));
		String cart = (String) httpSession.getAttribute("cart");

		String[] productsInCart = cart.split("\n");
		for (String product : productsInCart) {
			String[] idAndQuantity = product.split(",");
			if (idAndQuantity.length == 2) {
				int productId = Integer.parseInt(idAndQuantity[0]);
				int quantity = Integer.parseInt(idAndQuantity[1]);
				new ProductPojo().purchaseProduct(productId, customerId, quantity, request.getParameter("paymentMethod"));
			}
		}

		httpSession.setAttribute("cart", null);
		response.sendRedirect("products.jsp");
		return;
	}

}
