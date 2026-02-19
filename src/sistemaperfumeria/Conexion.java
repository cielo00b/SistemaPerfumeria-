package sistemaperfumeria;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Conexion {
    Connection con;

    public Connection conectar() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            
            String db = "jdbc:mysql://localhost:3306/perfumeria_tablas";
            
            con = DriverManager.getConnection(db, "root", "bellita2.0");
            return con;
        } catch (ClassNotFoundException | SQLException e) {
            System.err.println("Error de conexión: " + e);
            return null;
        }
    } // Cierre del método
} // Cierre de la clase