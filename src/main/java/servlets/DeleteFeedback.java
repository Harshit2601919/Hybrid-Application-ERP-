package servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.FeedbackPojo;

import java.io.IOException;

/**
 * Servlet implementation class DeleteFeedack
 */
@WebServlet("/DeleteFeedback")
public class DeleteFeedback extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public DeleteFeedback() {
		super();

	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		HttpSession httpSession = request.getSession();
		int feedbackID = Integer.parseInt(request.getParameter("feedbackId"));
		int customerId = Integer.parseInt(String.valueOf(httpSession.getAttribute("id")));
		int productID = Integer.parseInt(request.getParameter("productId"));

		FeedbackPojo feedback = new FeedbackPojo();

		feedback.deleteFeedback(feedbackID, customerId);

		response.sendRedirect("productDetail.jsp?id=" + productID); // Redirect to feedback list after deletion
	}

	protected void doDelete(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		int feedbackID = Integer.parseInt(request.getParameter("fid"));
		int customerId = Integer.parseInt(request.getParameter("cid"));
		FeedbackPojo feedback = new FeedbackPojo();
		feedback.deleteFeedback(feedbackID, customerId);

		response.sendRedirect("displayfeedback.jsp"); // Redirect to feedback list after deletion
	}
}
