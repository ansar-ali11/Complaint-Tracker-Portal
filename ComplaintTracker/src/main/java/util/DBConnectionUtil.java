package util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnectionUtil {

	private static Connection con = null;
    private static String Driver = "com.mysql.cj.jdbc.Driver";
    private static String URL = "jdbc:mysql://complaintdb.cj40gc0mqjfb.ap-south-1.rds.amazonaws.com:3306/complaintdb";
    private static String Username = "admin";
    
    private static String Password = "Rocky78644";

    public static Connection getConn() {
        try {
            Class.forName(Driver);
            con = DriverManager.getConnection(URL, Username, Password);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return con;
    }
}
