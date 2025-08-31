package servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.UserPojo;

import java.io.IOException;

/**
 * Servlet implementation class AuthenticationServlet
 */
@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public RegisterServlet() {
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
		UserPojo pojo = new UserPojo();
		String email = request.getParameter("email");
		String password = request.getParameter("password");
		String cpassword = request.getParameter("cpassword");
		String name = request.getParameter("name");

		pojo.setName(name);
		pojo.setMailId(email);
		pojo.setPassword(password);
		pojo.setRole("customer");

		if (!cpassword.equals(password)) {
			request.setAttribute("message", "passwords do not match!");
			request.getRequestDispatcher("register.jsp").forward(request, response);
			return;
		}
		
		pojo.registerUser(pojo);

		response.sendRedirect("login.jsp");
	}

}
