package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import model.Usuario;
import sistemaperfumeria.Conexion;

public class UsuarioDAO {
    Conexion conectar = new Conexion();
    Connection con;
    PreparedStatement ps;
    ResultSet rs;

    public Usuario login(String nombre, String password) {
        Usuario user = new Usuario();
        //consulta para buscar el usuario y su clave
        String sql = "SELECT * FROM USUARIO WHERE Nombre = ? AND Contraseña = ?";
        
        try {
            con = conectar.conectar();
            ps = con.prepareStatement(sql);
            ps.setString(1, nombre);
            ps.setString(2, password);
            rs = ps.executeQuery();
            
            if (rs.next()) {
         
                user.setId(rs.getInt("ID_usuario"));
                user.setNombre(rs.getString("Nombre"));
                user.setApellido(rs.getString("Apellido"));
                
            }
        } catch (Exception e) {
            System.out.println("Error en login: " + e.getMessage());
        }
        return user;
    }
}