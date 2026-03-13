package p1;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    public static Connection getCon() {

        Connection con = null;

        try {

            Class.forName("oracle.jdbc.driver.OracleDriver");

            con = DriverManager.getConnection(
                    "jdbc:oracle:thin:@localhost:1521:orcl",
                    "testuser",
                    "test123");

        } catch (Exception e) {
            e.printStackTrace();
        }

        return con;
    }
}