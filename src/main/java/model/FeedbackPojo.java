package model;

import java.util.List;

import implementors.UserFunctionality;

public class FeedbackPojo {
	
	private int productID;
	private String customerName;
	private String comments;
	private int ratings;
	private java.sql.Timestamp timestamp;
	private int feedbackID;
	private int customerId;

	public int getFeedbackID() {
		return feedbackID;
	}

	public void setFeedbackID(int feedbackID) {
		this.feedbackID = feedbackID;
	}

	public int getProductID() {
		return productID;
	}

	public void setProductID(int productID) {
		this.productID = productID;
	}

	public String getCustomerName() {
		return customerName;
	}

	public void setCustomerName(String customerName) {
		this.customerName = customerName;
	}

	public String getComments() {
		return comments;
	}

	public void setComments(String comments) {
		this.comments = comments;
	}

	public int getRatings() {
		return ratings;
	}

	public void setRatings(int ratings) {
		this.ratings = ratings;
	}


	public java.sql.Timestamp getTimestamp() {
		return timestamp;
	}

	public void setTimestamp(java.sql.Timestamp timestamp) {
		this.timestamp = timestamp;
	}
	
	public void addFeedback(int productId, int customerId, int ratings, String comments) {
		new UserFunctionality().addFeedback(productId, customerId, ratings, comments);
	}
	
	public void updateFeedback(int feedbackID, int customerId, int ratings, String comments) {
        new UserFunctionality().updateFeedback( feedbackID, customerId, ratings, comments);
    }
	
	public void deleteFeedback(int feedbackId,int customerId) {
        new UserFunctionality().deleteFeedback(feedbackId,customerId);
    }

	public List<FeedbackPojo> getAllFeedbacks(int productId) {
		return new UserFunctionality().getAllFeedbacks(productId);
	}
	
	public List<FeedbackPojo> getAllFeedbacks() {
		return new UserFunctionality().getAllFeedbacks();
	}

	public int getCustomerId() {
		return customerId;
	}

	public void setCustomerId(int customerId) {
		this.customerId = customerId;
	}
}
