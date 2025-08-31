package servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.FeedbackPojo;

import java.io.IOException;
import java.util.List;


@WebServlet("/GetAllFeedback")
public class GetAllFeedback extends HttpServlet {
	private static final long serialVersionUID = 1L;
   
    public GetAllFeedback() {
        super();

    }


	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		try {
            int productId = Integer.parseInt(request.getParameter("productId"));
            
            FeedbackPojo feedbackPojo = new FeedbackPojo();
            List<FeedbackPojo> feedbacks = feedbackPojo.getAllFeedbacks(productId);
            
            request.setAttribute("feedbacks", feedbacks);
            request.getRequestDispatcher("/WEB-INF/views/displayfeedback.jsp")
                  .forward(request, response);
                  
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid product ID");
        } catch (Exception e) {
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, 
                             "Error retrieving feedbacks");
	}

	}
}
