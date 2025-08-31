package implementors;

import java.sql.CallableStatement;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import jdbc.GetConnection;
import model.UserPojo;

public class UserAuthentication implements interfaces.UserAuthentication {

	@Override
	public boolean signUp(UserPojo pojo) {
		// TODO Auto-generated method stub
		try {
			CallableStatement callableStatement = GetConnection.getConnection().prepareCall("call register_user(?,?,?,?)");
			callableStatement.setString(1, pojo.getName());
			callableStatement.setString(2, pojo.getPassword());
			callableStatement.setString(3, pojo.getMailId());
			callableStatement.setString(4,"customer");
			callableStatement.execute();
			return true;
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
			return false;
		}
	}

	@Override
	public boolean login(UserPojo pojo) {
	    try {
	        CallableStatement callableStatement = GetConnection.getConnection().prepareCall("{? = CALL login_user(?,?,?)}");

	        callableStatement.registerOutParameter(1, java.sql.Types.VARCHAR);
	        callableStatement.setString(2, pojo.getMailId());
	        callableStatement.setString(3, pojo.getPassword());
	        callableStatement.setString(4, pojo.getRole());
	        callableStatement.execute();
	        
	        String result = callableStatement.getString(1);
	        
	        if ("Login Successful".equals(result)) {
	            return true;
	        } else {
	            return false;
	        }
	    } catch (SQLException e) {
	        return false;
	    }
	}
	
	@Override
	public int getUserId(String email) {
	    try {
	        CallableStatement callableStatement = GetConnection.getConnection().prepareCall("{? = CALL get_user_id(?)}");

	        callableStatement.registerOutParameter(1, java.sql.Types.VARCHAR);
	        callableStatement.setString(2, email);
	        callableStatement.execute();
	        
	        return callableStatement.getInt(1);
	    } catch (SQLException e) {
	        return 0;
	    }
	}


}