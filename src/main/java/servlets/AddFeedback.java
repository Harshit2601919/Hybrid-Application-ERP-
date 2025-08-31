package servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

import model.FeedbackPojo;
import model.ProductPojo;
import jdbc.GetConnection;
import java.sql.CallableStatement;

@WebServlet("/AddFeedback")
public class AddFeedback extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public AddFeedback() {
        super();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();

        // Get the feedback data from the request
        int ratings = Integer.parseInt(request.getParameter("ratings"));
        String comments = request.getParameter("comments");
        int productId = Integer.parseInt(request.getParameter("productId"));
        int customerId = Integer.parseInt(String.valueOf(session.getAttribute("id")));

        // Create a new FeedbackPojo instance to store the feedback
        FeedbackPojo feedback = new FeedbackPojo();
        feedback.setProductID(productId);
        feedback.setRatings(ratings);
        feedback.setComments(comments);

        // Call stored procedure to add feedback to the database
       
        new FeedbackPojo().addFeedback(productId, customerId, ratings, comments);
        response.sendRedirect("productDetail.jsp?id=" + productId);
        
    }
}
