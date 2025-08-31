package servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

import model.UserPojo;

@WebServlet("/Deactivate")
public class Deactivate extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public Deactivate() {
        super();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();

        // Get user_id and admin_id from the request
        int userId = Integer.parseInt(request.getParameter("user_id"));
        int adminId = Integer.parseInt(String.valueOf(session.getAttribute("id")));

        // Activate user
        UserPojo user = new UserPojo();
        user.deactivateUser(userId, adminId);

        response.sendRedirect("usermanagement.jsp"); // Redirect to user list or relevant page
    }
}
