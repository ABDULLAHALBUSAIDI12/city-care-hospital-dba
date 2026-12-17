import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

/**
 * City Care Hospital - JDBC client that tests the connection to Oracle Database 10g.
 *
 * Compile:  javac OracleConnectionTest.java
 * Run    :  java -cp .;C:\oracle\product\10.2.0\db_1\jdbc\lib\ojdbc14.jar OracleConnectionTest
 */
public class OracleConnectionTest {

    // jdbc:oracle:thin:@<host>:<listener port>:<SID>
    private static final String URL      = "jdbc:oracle:thin:@localhost:1521:orcl";
    private static final String USER     = "system";
    private static final String PASSWORD = "your_password";   // change to your own password

    public static void main(String[] args) {
        Connection con = null;
        Statement  st  = null;
        ResultSet  rs  = null;
        try {
            // Step 1: load the Oracle JDBC thin driver (it is inside ojdbc14.jar)
            Class.forName("oracle.jdbc.driver.OracleDriver");

            // Step 2: open the connection through the Oracle Net Listener
            con = DriverManager.getConnection(URL, USER, PASSWORD);
            System.out.println("Connection to Oracle Database was successful.");

            // Step 3: run a test query on the server
            st = con.createStatement();
            rs = st.executeQuery(
                "SELECT USER, TO_CHAR(SYSDATE, 'DD-MON-YYYY HH24:MI:SS') FROM dual");
            while (rs.next()) {
                System.out.println("Connected as : " + rs.getString(1));
                System.out.println("Server time  : " + rs.getString(2));
            }
            rs.close();

            // Step 4: show the database version to prove the server answered
            rs = st.executeQuery("SELECT banner FROM v$version");
            while (rs.next()) {
                System.out.println(rs.getString(1));
            }
        } catch (ClassNotFoundException e) {
            System.out.println("JDBC driver not found. Check that ojdbc14.jar is in the classpath.");
        } catch (SQLException e) {
            System.out.println("Connection failed: " + e.getMessage());
        } finally {
            // Step 5: always close the resources
            try { if (rs  != null) rs.close();  } catch (SQLException e) { /* ignore */ }
            try { if (st  != null) st.close();  } catch (SQLException e) { /* ignore */ }
            try { if (con != null) con.close(); } catch (SQLException e) { /* ignore */ }
        }
    }
}
