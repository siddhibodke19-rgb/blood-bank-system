package project;

import java.sql.Connection;
import java.sql.DriverManager;

public class  ConnectionProvider{
    public static Connection getCon() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            return DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/bloodbank",
                "root",
                "siddhi19"
            );
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}
