package implementors;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import jdbc.GetConnection;

public class Feedback {
	public static List<Map<String, Object>> getCustomerFeedback() {
	    List<Map<String, Object>> feedbacks = new ArrayList<>();
	    try {
	        String sql = "SELECT f.productid, p.productname, c.customername, c.customerid, f.comments " +
	                     "FROM customer c " +
	                     "JOIN feedback f ON c.customerid = f.customerid " +
	                     "JOIN products p ON f.productid = p.productid";
	        PreparedStatement ps = GetConnection.getConnection().prepareStatement(sql);
	        ResultSet rs = ps.executeQuery();
	        while (rs.next()) {
	            Map<String, Object> feedback = new HashMap<>();
	            feedback.put("productid", rs.getInt("productid"));
	            feedback.put("productname", rs.getString("productname"));
	            feedback.put("customername", rs.getString("customername"));
	            feedback.put("customerid", rs.getInt("customerid"));
	            feedback.put("comments", rs.getString("comments"));
	            feedbacks.add(feedback);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return feedbacks;
	}
}