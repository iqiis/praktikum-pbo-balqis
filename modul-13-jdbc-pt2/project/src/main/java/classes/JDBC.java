package classes;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;

public class JDBC {
    private static final String URL = "jdbc:mysql://localhost:3306/test?useSSL=false&serverTimezone=UTC";
    private static final String USER = "root";
    private static final String PASSWORD = "";

    public Connection con;
    public Statement stmt;
    public boolean isConnected = false;
    public String message = "";

    public JDBC() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(URL, USER, PASSWORD);
            stmt = con.createStatement();
            isConnected = true;
            message = "DB connected";
        } catch (Exception e) {
            isConnected = false;
            message = "DB connection failed: " + e.getMessage();
        }
    }

    public Connection getConnection() {
        return con;
    }

    public int runQuery(String query) {
        int result = 0;
        try {
            if (isConnected && stmt != null) {
                result = stmt.executeUpdate(query);
                message = "info: " + result + " rows affected";
            }
        } catch (Exception e) {
            message = "Query error: " + e.getMessage();
        }
        return result;
    }

    public ResultSet getData(String query) {
        ResultSet rs = null;
        try {
            if (isConnected && stmt != null) {
                rs = stmt.executeQuery(query);
            }
        } catch (Exception e) {
            message = "Select error: " + e.getMessage();
        }
        return rs;
    }

    public void disconnect() {
        try {
            if (stmt != null) {
                stmt.close();
            }
            if (con != null) {
                con.close();
            }
            isConnected = false;
            message = "DB disconnected";
        } catch (Exception e) {
            message = "Disconnect error: " + e.getMessage();
        }
    }
}