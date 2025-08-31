package implementors;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import jdbc.GetConnection;

public class Login {

    
    public static boolean authenticate(String email, String password) {
        String sql = "SELECT * FROM user WHERE email = ? AND password = ?";
        try {
            PreparedStatement ps = GetConnection.getConnection().prepareStatement(sql);
            ps.setString(1, email);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();
           
            return rs.next();
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

}