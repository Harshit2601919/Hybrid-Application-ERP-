package servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.CustomerPojo;

import java.io.IOException;

/**
 * Servlet implementation class EditDetails
 */
@WebServlet("/EditDetails")
public class EditDetails extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public EditDetails() {
        super();
        // TODO Auto-generated constructor stub
    }
    
	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		HttpSession session = request.getSession();
		
		int customerId = Integer.parseInt(String.valueOf(session.getAttribute("id")));
		String name = request.getParameter("name");
		String phone = request.getParameter("phone");
		String email = request.getParameter("email");
		String address = request.getParameter("address");
		
		CustomerPojo customerPojo = new CustomerPojo();
		customerPojo.setCustomerId(customerId);
		customerPojo.setName(name);
		customerPojo.setPhoneNumber(Long.parseLong(phone));
		customerPojo.setEmail(email);
		customerPojo.setAddress(address);
		
		customerPojo.editCustomerDetails(customerPojo);
		
		response.sendRedirect("cart.jsp");
	}

}
