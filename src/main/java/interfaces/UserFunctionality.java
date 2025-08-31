package interfaces;
import java.util.List;

import model.FeedbackPojo;
import model.ProductPojo;
import model.UserPojo;
public interface UserFunctionality {
	
	void purchaseProduct(int productId, int customerId, int quantity, String paymentMethod);
	void addFeedback(int productId , int customerId, int ratings, String comments);
	void updateFeedback(int feedbackId, int customerId, int ratings, String comments);
	void  deleteFeedback(int feedbackId,int customerId);
	List<FeedbackPojo> getAllFeedbacks(int productId);
	List<FeedbackPojo> getAllFeedbacks();
	List<ProductPojo> browseProduct();
	ProductPojo getProductDetail(int productId);
	
	boolean activateUser(int userId, int adminId);
	boolean deactivateUser(int userId, int adminId);
}
