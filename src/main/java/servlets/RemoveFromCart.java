package servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

/**
 * Servlet implementation class RemoveFromCart
 */
@WebServlet("/RemoveFromCart")
public class RemoveFromCart extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public RemoveFromCart() {
        super();
        // TODO Auto-generated constructor stub
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int productId = Integer.parseInt(request.getParameter("productId"));
        HttpSession httpSession = request.getSession();
        String cart = (String) httpSession.getAttribute("cart");

        if (cart != null) {
            StringBuilder updatedCart = new StringBuilder();
            String[] productsInCart = cart.split("\n");

            for (String product : productsInCart) {
                String[] idAndQuantity = product.split(",");
                int id = Integer.parseInt(idAndQuantity[0]);

                if (id != productId) {
                    updatedCart.append(product).append("\n");
                }
            }

            if (updatedCart.length() > 0) {
                httpSession.setAttribute("cart", updatedCart.toString());
            } else {
                httpSession.setAttribute("cart", null);
            }
        }

        String newCart = (String) httpSession.getAttribute("cart");

        response.setContentType("text/plain");
        response.setCharacterEncoding("UTF-8");
        response.getWriter().write(newCart == null ? "" : newCart);
    }

}
