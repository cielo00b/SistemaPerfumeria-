package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.Producto;
import sistemaperfumeria.Conexion;

public class ProductoDAO {
    //variables de conexión
    Conexion conectar = new Conexion();
    Connection con;
    PreparedStatement ps;
    ResultSet rs;

    //metodo para traer todos los productos
    public List<Producto> listar() {
        List<Producto> lista = new ArrayList<>();
        String sql = "SELECT p.ID_producto, p.Nombre, m.Nombre_marca, p.Precio_venta, p.Stock, p.imagen_ruta " +
                     "FROM PRODUCTO p JOIN MARCA m ON p.ID_marca = m.ID_marca";
        try {
            con = conectar.conectar();
            ps = con.prepareStatement(sql);
            rs = ps.executeQuery();
            while (rs.next()) {
                Producto prod = new Producto();
                prod.setId(rs.getInt("ID_producto"));
                prod.setNombre(rs.getString("Nombre"));
                prod.setMarca(rs.getString("Nombre_marca"));
                prod.setPrecioVenta(rs.getDouble("Precio_venta"));
                prod.setStock(rs.getInt("Stock"));
                prod.setImagen_ruta(rs.getString("imagen_ruta"));
                lista.add(prod);
            }
        } catch (Exception e) {
            System.out.println("Error al listar: " + e.getMessage());
        }
        return lista;
    }

    //metodo para buscar productos por nombre
    public List<Producto> buscar(String busqueda) {
        List<Producto> lista = new ArrayList<>();
        String sql = "SELECT p.Nombre, m.Nombre_marca, p.Precio_venta, p.Stock, p.imagen_ruta " +
                     "FROM PRODUCTO p JOIN MARCA m ON p.ID_marca = m.ID_marca WHERE p.Nombre LIKE ?";
        try {
            con = conectar.conectar();
            ps = con.prepareStatement(sql);
            ps.setString(1, "%" + busqueda + "%"); 
            rs = ps.executeQuery();
            while (rs.next()) {
                Producto prod = new Producto();
                prod.setNombre(rs.getString("Nombre"));
                prod.setMarca(rs.getString("Nombre_marca"));
                prod.setPrecioVenta(rs.getDouble("Precio_venta"));
                prod.setStock(rs.getInt("Stock"));
                prod.setImagen_ruta(rs.getString("imagen_ruta"));
                lista.add(prod);
            }
        } catch (Exception e) {
            System.out.println("Error al buscar: " + e.getMessage());
        }
        return lista;
    }

    // metodos para las notas de configuración
    public String obtenerNota() {
        String nota = "";
        try {
            con = conectar.conectar();
            ps = con.prepareStatement("SELECT contenido FROM notas_config WHERE id = 1");
            rs = ps.executeQuery();
            if (rs.next()) nota = rs.getString("contenido");
        } catch (Exception e) {
            System.out.println("Error nota: " + e.getMessage());
        }
        return nota;
    }

    public boolean guardarNota(String nota) {
        try {
            con = conectar.conectar();
            ps = con.prepareStatement("UPDATE notas_config SET contenido = ? WHERE id = 1");
            ps.setString(1, nota);
            ps.execute();
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    //metodos de estadísticas y resúmenes
    public double[] obtenerResumenVentas() {
        double[] resumen = {0, 0}; 
        try {
            con = conectar.conectar();
            ps = con.prepareStatement("SELECT COUNT(id_venta), SUM(total_venta) FROM ventas WHERE fecha_venta = CURDATE()");
            rs = ps.executeQuery();
            if (rs.next()) {
                resumen[0] = rs.getDouble(1); 
                resumen[1] = rs.getDouble(2); 
            }
        } catch (Exception e) { }
        return resumen;
    }

    public double[] obtenerTotalesInventario() {
        double[] totales = {0, 0, 0}; 
        try {
            con = conectar.conectar();
            //total Stock
            ps = con.prepareStatement("SELECT SUM(stock) FROM producto");
            rs = ps.executeQuery();
            if (rs.next()) totales[0] = rs.getDouble(1);
            //bajo Stock
            ps = con.prepareStatement("SELECT COUNT(*) FROM producto WHERE stock < 5");
            rs = ps.executeQuery();
            if (rs.next()) totales[1] = rs.getDouble(1);
            //por vencer
            ps = con.prepareStatement("SELECT COUNT(*) FROM producto WHERE DATEDIFF(fecha_vencimiento, CURDATE()) <= 30");
            rs = ps.executeQuery();
            if (rs.next()) totales[2] = rs.getDouble(1);
        } catch (Exception e) { }
        return totales;
    }

    public List<Producto> obtenerDestacados() {
        List<Producto> lista = new ArrayList<>();
        try {
            con = conectar.conectar();
            ps = con.prepareStatement("SELECT Nombre, Precio_venta, imagen_ruta FROM PRODUCTO ORDER BY Stock DESC LIMIT 4");
            rs = ps.executeQuery();
            while (rs.next()) {
                Producto p = new Producto();
                p.setNombre(rs.getString("Nombre"));
                p.setPrecioVenta(rs.getDouble("Precio_venta"));
                p.setImagen_ruta(rs.getString("imagen_ruta"));
                lista.add(p);
            }
        } catch (Exception e) { }
        return lista;
    }

    public int[] obtenerResumenPedidos() {
        int[] resumen = {0, 0, 0}; 
        try {
            con = conectar.conectar();
            ps = con.prepareStatement("SELECT COUNT(*) FROM pedidos WHERE fecha = CURDATE()");
            rs = ps.executeQuery();
            if (rs.next()) resumen[0] = rs.getInt(1);
        } catch (Exception e) { }
        return resumen;
    }

    public List<Object[]> listarPedidos() {
        List<Object[]> lista = new ArrayList<>();
        try {
            con = conectar.conectar();
            ps = con.prepareStatement("SELECT id_pedido, cliente, productos, estado, fecha, total FROM pedidos ORDER BY id_pedido DESC");
            rs = ps.executeQuery();
            while (rs.next()) {
                Object[] fila = {"#" + rs.getInt(1), rs.getString(2), rs.getString(3), rs.getString(4), rs.getString(5), "$" + rs.getDouble(6)};
                lista.add(fila);
            }
        } catch (Exception e) { }
        return lista;
    }

    public List<Object[]> listarClientesResumen() {
        List<Object[]> lista = new ArrayList<>();
        try {
            con = conectar.conectar();
            ps = con.prepareStatement("SELECT id, nombre, telefono, email, ultima_compra FROM clientes LIMIT 4");
            rs = ps.executeQuery();
            while (rs.next()) {
                lista.add(new Object[]{rs.getInt(1), rs.getString(2), rs.getString(3), rs.getString(4), rs.getDate(5)});
            }
        } catch (Exception e) { }
        return lista;
    }

    public int[] obtenerResumenClientes() {
        int[] datos = {0, 0};
        try {
            con = conectar.conectar();
            ps = con.prepareStatement("SELECT COUNT(*) FROM clientes");
            rs = ps.executeQuery();
            if (rs.next()) datos[0] = rs.getInt(1);
        } catch (Exception e) { }
        return datos;
    }

    public Object[] buscarDetalleDirecto(int id) {
        Object[] detalle = new Object[5];
        String sql = "SELECT p.Nombre, m.Nombre_marca, p.Precio_venta, p.Descripcion, p.imagen_ruta " +
                     "FROM PRODUCTO p JOIN MARCA m ON p.ID_marca = m.ID_marca WHERE p.ID_producto = ?";
        try {
            con = conectar.conectar();
            ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            rs = ps.executeQuery();
            if (rs.next()) {
                detalle[0] = rs.getString(1); detalle[1] = rs.getString(2);
                detalle[2] = rs.getDouble(3); detalle[3] = rs.getString(4);
                detalle[4] = rs.getString(5);
            }
        } catch (Exception e) { }
        return detalle;
    }
}