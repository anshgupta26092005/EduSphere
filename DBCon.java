package DB;

import java.sql.*;

public class DBCon {

    public Connection con;
    public Statement stmt;
    public ResultSet rst;
    public PreparedStatement pstmt;

    public DBCon() {
        try {
            Class.forName("com.mysql.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/edusphere", "root", "root");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

}
