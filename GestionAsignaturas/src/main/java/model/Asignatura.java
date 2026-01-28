package model;

public class Asignatura {
    
    // Estos atributos deben coincidir con las columnas de la base de datos
    private int id;
    private String nombre;
    private String codigo;

    // 1. Constructor vacío 
    public Asignatura() {
    }

    // 2. Constructor con todos los datos (para crear asignaturas nuevas)
    public Asignatura(int id, String nombre, String codigo) {
        this.id = id;
        this.nombre = nombre;
        this.codigo = codigo;
    }
    
    // 3. Constructor sin ID (para cuando insertamos una nueva y aún no tiene ID)
    public Asignatura(String nombre, String codigo) {
        this.nombre = nombre;
        this.codigo = codigo;
    }

    // 4. Getters y Setters (Para leer y escribir los datos)
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getCodigo() {
        return codigo;
    }

    public void setCodigo(String codigo) {
        this.codigo = codigo;
    }
}