package util;

import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.util.Properties;

public class DBConnection {

    private static String url;
    private static String user;
    private static String password;

    static {
        // 1. Check environment variables first
        url = System.getenv("DB_URL");
        user = System.getenv("DB_USER");
        password = System.getenv("DB_PASS");

        // 2. Load from db.properties if environment variables are not set
        if (url == null || user == null || password == null) {
            try (InputStream input = DBConnection.class.getClassLoader().getResourceAsStream("db.properties")) {
                if (input != null) {
                    Properties prop = new Properties();
                    prop.load(input);
                    if (url == null) url = prop.getProperty("db.url");
                    if (user == null) user = prop.getProperty("db.user");
                    if (password == null) password = prop.getProperty("db.password");
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        // Fallbacks if not configured elsewhere
        if (url == null || url.trim().isEmpty()) {
            url = "jdbc:mysql://localhost:3306/lightlab_db?useSSL=false&serverTimezone=UTC";
        }
        if (user == null || user.trim().isEmpty()) {
            user = "root";
        }
        if (password == null) {
            password = "";
        }
    }

    public static Connection getConnection() {
        Connection conn = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(url, user, password);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return conn;
    }
}