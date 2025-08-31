package servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.FeedbackPojo;

import java.io.IOException;

/**
 * Servlet implementation class DeleteFeedack
 */
@WebServlet("/DeleteFeedbackAdmin")
public class DeleteFeedbackAdmin extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public DeleteFeedbackAdmin() {
		super();

	}
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		int feedbackID = Integer.parseInt(request.getParameter("fid"));
		int customerId = Integer.parseInt(request.getParameter("cid"));
		FeedbackPojo feedback = new FeedbackPojo();
		feedback.deleteFeedback(feedbackID, customerId);

		response.sendRedirect("displayfeedback.jsp"); // Redirect to feedback list after deletion
	}
}
