package model;

public class Producto {
    //atributos (las características del producto)
    private int id;
    private String nombre;
    private double precioVenta;
    private int stock;
    private String nombre_marca; 
    private String imagen_ruta;

    //constructor vacío
    public Producto() {
    }

    //getters y setters (para leer y escribir datos)
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }

    public double getPrecioVenta() { return precioVenta; }
    public void setPrecioVenta(double precioVenta) { this.precioVenta = precioVenta; }

    public int getStock() { return stock; }
    public void setStock(int stock) { this.stock = stock; }

    public String getNombre_marca() { return nombre_marca; }
    public void setMarca(String nombre_marca) { this.nombre_marca = nombre_marca; }

    public String getImagen_ruta() { return imagen_ruta; }
    public void setImagen_ruta(String imagen_ruta) { this.imagen_ruta = imagen_ruta; }
}