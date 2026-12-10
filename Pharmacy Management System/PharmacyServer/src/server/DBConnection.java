package server;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    private static final String URL =
            "jdbc:mysql://localhost:3306/pharmacy_db"
            + "?useSSL=false"
            + "&serverTimezone=UTC";

    // Configure these environment variables on your computer before running.
    private static final String USER = System.getenv().getOrDefault("PHARMACY_DB_USER", "root");
    private static final String PASSWORD = System.getenv().getOrDefault("PHARMACY_DB_PASSWORD", "");


    public static Connection getConnection() {

        try {

            Class.forName(
                    "com.mysql.cj.jdbc.Driver"
            );

            return DriverManager.getConnection(
                    URL,
                    USER,
                    PASSWORD
            );

        } catch (Exception e) {

            e.printStackTrace();

            return null;
        }
    }
}