package implementors;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import jdbc.GetConnection;
import model.CustomerPojo;
import model.FeedbackPojo;

public class Customer implements interfaces.Customer {

	@Override
	public void editCustomerDetails(CustomerPojo cp) {
		// TODO Auto-generated method stub
		try {
			CallableStatement callableStatement = GetConnection.getConnection()
					.prepareCall("CALL edit_customer_details(?, ?, ?, ?, ?)");
			callableStatement.setInt(1, cp.getCustomerId());
			callableStatement.setString(2, cp.getName());
			callableStatement.setLong(3,cp.getPhoneNumber());
			callableStatement.setString(4, cp.getEmail());
			callableStatement.setString(5, cp.getAddress());

			callableStatement.execute();
			System.out.println("successful.");
		} catch (SQLException e) {
			System.err.println("Error: " + e.getMessage());
		}
	}

	@Override
	public CustomerPojo getCustomerDetails(CustomerPojo cp) {
		// TODO Auto-generated method stub
		CustomerPojo cp1 = new CustomerPojo();
		try (Connection connection = GetConnection.getConnection()) {
			PreparedStatement callableStatement = connection.prepareStatement("select * from customer where customer_id = ?;");
			callableStatement.setInt(1, cp.getCustomerId());
			ResultSet resultSet = callableStatement.executeQuery();
			while (resultSet.next()) {
				cp1.setCustomerId(resultSet.getInt("customer_id"));
				cp1.setName(resultSet.getString("customer_name"));
				cp1.setEmail(resultSet.getString("email"));
				cp1.setPhoneNumber(resultSet.getLong("phone"));
				cp1.setAddress(resultSet.getString("address"));
			}
		} catch (SQLException e) {
			System.err.println("Error fetching feedbacks: " + e.getMessage());
		}
		return cp1;
	}
}
