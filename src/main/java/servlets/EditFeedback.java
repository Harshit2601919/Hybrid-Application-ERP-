package servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.FeedbackPojo;

import java.io.IOException;


@WebServlet("/EditFeedback")
public class EditFeedback extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
   
    public EditFeedback() {
        super();
       
    }

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		 int feedbackID = Integer.parseInt(request.getParameter("feedbackID"));
	        int customerId = Integer.parseInt(request.getParameter("customerID"));
	        int ratings = Integer.parseInt(request.getParameter("ratings"));
	        String comments = request.getParameter("comments");

	        FeedbackPojo feedback = new FeedbackPojo();
	        feedback.updateFeedback(feedbackID, customerId, ratings, comments);

	        response.sendRedirect("ProductDetails.jsp"); // Redirect to updated feedback list
	    }
	}
