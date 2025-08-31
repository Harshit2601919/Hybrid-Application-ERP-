package servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.UserPojo;

import java.io.IOException;

/**
 * Servlet implementation class LoginServlet
 */
@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public LoginServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		UserPojo pojo = new UserPojo();
		
		String email = request.getParameter("email");
		String password = request.getParameter("password");
		String role = request.getParameter("role");
		
		pojo.setMailId(email);
		pojo.setPassword(password);
		pojo.setRole(role);
		
		boolean isSuccess = pojo.loginUser(pojo);
		
		if(!isSuccess) {
	        request.setAttribute("message", "Invalid credentials or role!");
	        request.getRequestDispatcher("login.jsp").forward(request, response);
			return;
		} else {
			int id = pojo.getUserId(email);
			
			HttpSession httpSession = request.getSession();
			httpSession.setAttribute("email", email);
			httpSession.setAttribute("role", role);
			httpSession.setAttribute("id", id);
		}
		
		if(role.equals("customer")) {
			response.sendRedirect("products.jsp");
			return;
		}
		
		if(role.equals("admin")) {
			response.sendRedirect("dashboard.jsp");
			return;
		}

        request.setAttribute("message", "Invalid credentials or role!");
        request.getRequestDispatcher("login.jsp").forward(request, response);
        return;
	}

}
