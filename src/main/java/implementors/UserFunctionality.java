package implementors;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import model.FeedbackPojo;

import jdbc.GetConnection;
import model.ProductPojo;
import model.UserPojo;

public class UserFunctionality implements interfaces.UserFunctionality {

	@Override
	public void purchaseProduct(int productId, int customerId, int quantity, String paymentMethod) {
		try {
			CallableStatement callableStatement = GetConnection.getConnection()
					.prepareCall("CALL purchase_product(?, ?, ?, ?)");
			callableStatement.setInt(1, customerId);
			callableStatement.setInt(2, productId);
			callableStatement.setInt(3, quantity);
			callableStatement.setString(4, paymentMethod);

			callableStatement.execute();
			System.out.println("Purchase successful.");
		} catch (SQLException e) {
			System.err.println("Error during purchase: " + e.getMessage());
		}
	}

	@Override
	public List<FeedbackPojo> getAllFeedbacks(int productId) {
		List<FeedbackPojo> feedbackList = new ArrayList<>();
		try (Connection connection = GetConnection.getConnection()) {
			CallableStatement callableStatement = connection.prepareCall("CALL get_all_feedbacks(?)");
			callableStatement.setInt(1, productId);

			ResultSet resultSet = callableStatement.executeQuery();
			while (resultSet.next()) {
				FeedbackPojo feedback = new FeedbackPojo();
				feedback.setFeedbackID(resultSet.getInt("feedback_id"));
				feedback.setCustomerName(resultSet.getString("customer_name"));
				feedback.setRatings(resultSet.getInt("ratings"));
				feedback.setComments(resultSet.getString("comments"));
				feedback.setTimestamp(resultSet.getTimestamp("created_date"));
				
				feedbackList.add(feedback);
			}
		} catch (SQLException e) {
			System.err.println("Error fetching feedbacks: " + e.getMessage());
		}
		return feedbackList;
	}
	
	@Override
	public List<FeedbackPojo> getAllFeedbacks() {
		List<FeedbackPojo> feedbackList = new ArrayList<>();
		try (Connection connection = GetConnection.getConnection()) {
			PreparedStatement callableStatement = connection.prepareStatement("select * from feedback join customer where customer.customer_id = feedback.customer_id;");

			ResultSet resultSet = callableStatement.executeQuery();
			while (resultSet.next()) {
				FeedbackPojo feedback = new FeedbackPojo();
				feedback.setFeedbackID(resultSet.getInt("feedback_id"));
				feedback.setCustomerName(resultSet.getString("customer_name"));
				feedback.setRatings(resultSet.getInt("ratings"));
				feedback.setComments(resultSet.getString("comments"));
				feedback.setTimestamp(resultSet.getTimestamp("created_date"));
				feedback.setCustomerId(resultSet.getInt("customer_id"));
				feedbackList.add(feedback);
			}
		} catch (SQLException e) {
			System.err.println("Error fetching feedbacks: " + e.getMessage());
		}
		return feedbackList;
	}

	@Override
	public void addFeedback(int productId, int customerId, int ratings, String comments) {
		try (Connection connection = GetConnection.getConnection()) {
			CallableStatement callableStatement = connection.prepareCall("CALL add_feedback(?, ?, ?, ?)");
			callableStatement.setInt(1, productId);
			callableStatement.setInt(2, customerId);
			callableStatement.setInt(3, ratings);
			callableStatement.setString(4, comments);

			callableStatement.execute();
			System.out.println("Feedback added successfully.");
		} catch (SQLException e) {
			System.err.println("Error adding feedback: " + e.getMessage());
		}
	}

	@Override
	public void updateFeedback(int feedbackId, int customerId, int ratings, String comments) {
		try (Connection connection = GetConnection.getConnection()) {
			CallableStatement callableStatement = connection.prepareCall("CALL update_feedback(?, ?, ?, ?)");
			callableStatement.setInt(1, feedbackId);
			callableStatement.setInt(2, customerId);
			callableStatement.setInt(3, ratings);
			callableStatement.setString(4, comments);

			callableStatement.execute();
			System.out.println("Feedback updated successfully.");
		} catch (SQLException e) {
			System.err.println("Error updating feedback: " + e.getMessage());
		}
	}

	@Override
	public void deleteFeedback( int feedbackId,int customerId) {
		try (Connection connection = GetConnection.getConnection()) {
			CallableStatement callableStatement = connection.prepareCall("CALL delete_feedback(?, ?)");
			callableStatement.setInt(1, feedbackId);
			callableStatement.setInt(2, customerId);

			callableStatement.execute();
			System.out.println("Feedback deleted successfully.");
		} catch (SQLException e) {
			System.err.println("Error deleting feedback: " + e.getMessage());
		}
	}

	@Override
	public List<ProductPojo> browseProduct() {
	    List<ProductPojo> productList = new ArrayList<>();
	    String query = "SELECT product_id, product_name, cost, selling_price, stock, category, expiry_date, reorder_level, supplier_info, sales_data FROM product";

	    try (Connection connection = GetConnection.getConnection();
	         PreparedStatement preparedStatement = connection.prepareStatement(query);
	         ResultSet resultSet = preparedStatement.executeQuery()) {

	        while (resultSet.next()) {
	            ProductPojo product = new ProductPojo();
	            product.setProductID(resultSet.getInt("product_id"));
	            product.setName(resultSet.getString("product_name"));
	            product.setCost(resultSet.getDouble("cost")); // Using getDouble for cost
	            product.setSellingPrice(resultSet.getDouble("selling_price")); // Using getDouble for selling_price
	            product.setStock(resultSet.getInt("stock"));
	            product.setCategory(resultSet.getString("category"));
	            product.setExpiryDate(resultSet.getDate("expiry_date"));
	            product.setReorderLevel(resultSet.getInt("reorder_level"));
	            product.setSupplierInfo(resultSet.getString("supplier_info"));
	            product.setSalesData(resultSet.getInt("sales_data"));
	            productList.add(product);
	        }
	    } catch (SQLException e) {
	        System.err.println("Error fetching products: " + e.getMessage());
	    }

	    return productList;
	}
	
	@Override
	public ProductPojo getProductDetail(int productId) {
		// TODO Auto-generated method stub
	    ProductPojo product = new ProductPojo();
	    String query = "SELECT product_id, product_name, cost, selling_price, stock, category, expiry_date, reorder_level, supplier_info, sales_data FROM product where product_id = ?";

	    try (Connection connection = GetConnection.getConnection();) {
	    	
	    	PreparedStatement preparedStatement = connection.prepareStatement(query);
	    	preparedStatement.setInt(1, productId);
	    	
	        ResultSet resultSet = preparedStatement.executeQuery();

	        while (resultSet.next()) {
	            product.setProductID(resultSet.getInt("product_id"));
	            product.setName(resultSet.getString("product_name"));
	            product.setCost(resultSet.getDouble("cost"));
	            product.setSellingPrice(resultSet.getDouble("selling_price"));
	            product.setStock(resultSet.getInt("stock"));
	            product.setCategory(resultSet.getString("category"));
	            product.setExpiryDate(resultSet.getDate("expiry_date"));
	            product.setReorderLevel(resultSet.getInt("reorder_level"));
	            product.setSupplierInfo(resultSet.getString("supplier_info"));
	            product.setSalesData(resultSet.getInt("sales_data"));
	        }
	        
	        return product;
	    } catch (SQLException e) {
	        System.err.println("Error fetching products: " + e.getMessage());
	    }
		return null;
	}
	
	 public boolean activateUser(int userId, int adminId) {
	        try (Connection connection = GetConnection.getConnection()) {
	            CallableStatement callableStatement = connection.prepareCall("CALL activate_user(?, ?)");
	            callableStatement.setInt(1, userId);
	            callableStatement.setInt(2, adminId);

	            callableStatement.execute();
	            System.out.println("User activated successfully.");
	        } catch (SQLException e) {
	            System.err.println("Error activating user: " + e.getMessage());
	        }
			return false;
	    }

	    @Override
	    public boolean deactivateUser(int userId, int adminId) {
	        try (Connection connection = GetConnection.getConnection()) {
	            CallableStatement callableStatement = connection.prepareCall("CALL deactivate_user(?, ?)");
	            callableStatement.setInt(1, userId);
	            callableStatement.setInt(2, adminId);

	            callableStatement.execute();
	            System.out.println("User deactivated successfully.");
	        } catch (SQLException e) {
	            System.err.println("Error deactivating user: " + e.getMessage());
	        }
			return false;
	    }

	
	
}
