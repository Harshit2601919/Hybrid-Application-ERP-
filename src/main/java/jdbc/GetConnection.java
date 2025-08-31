package jdbc;

import java.sql.Connection;
import java.sql.DriverManager;

public class GetConnection {

    public static Connection getConnection() {
        Connection connection = null;
        try {
            Class.forName("com.mysql.jdbc.Driver");
            connection = DriverManager.getConnection("jdbc:mysql://localhost:3306/erp", "root", "root");
        } catch (Exception e) {
            // TODO: handle exception
        	e.printStackTrace();
        }
        return connection;
    }
}

