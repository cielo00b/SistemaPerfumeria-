package model;

public class Perfil {
    private int id_perfil;
    private String nombre_perfil; 

    //constructor vacio
    public Perfil() {
    }

    // Metodos Getters y Setters
    public int getId_perfil() {
        return id_perfil;
    }

    public void setId_perfil(int id_perfil) {
        this.id_perfil = id_perfil;
    }

    public String getNombre_perfil() {
        return nombre_perfil;
    }

    public void setNombre_perfil(String nombre_perfil) {
        this.nombre_perfil = nombre_perfil;
    }
}