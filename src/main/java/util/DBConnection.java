package util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    private static final String URL =
            "jdbc:mysql://localhost:3306/lightlab_db?useSSL=false&serverTimezone=UTC";

    private static final String USER =
//            System.getenv("DB_USER");
            "root";
    private static final String PASSWORD =
//            System.getenv("DB_PASS");
            "root123";
    public static Connection getConnection() {

        Connection conn = null;

        try {

            Class.forName(
                    "com.mysql.cj.jdbc.Driver"
            );

            conn = DriverManager.getConnection(
                    URL,
                    USER,
                    PASSWORD
            );

        } catch(Exception e) {

            e.printStackTrace();
        }

        return conn;
    }
}