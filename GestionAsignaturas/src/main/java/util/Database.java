package util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Database {

    // 1. Configuración de la conexión
    // Asegúrate de que el nombre de la base de datos es el que creamos (gestion_asignaturas_fp)
    private static final String URL = "jdbc:mysql://localhost:3306/gestion_asignaturas_fp?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";
    
    // 2. TUS DATOS DE MYSQL
    // IMPORTANTE: Si usas XAMPP, el usuario es "root" y la pass se deja vacía ""
    // Si al instalar MySQL pusiste una contraseña, escríbela entre las comillas de PASSWORD
    private static final String USER = "root"; 
    private static final String PASSWORD = ""; 

    /**
     * Método estático para obtener la conexión.
     * Lo llamaremos desde los JSP.
     */
    public static Connection getConnection() {
        Connection con = null;
        try {
            // Cargamos el driver que bajamos con Maven
            Class.forName("com.mysql.cj.jdbc.Driver");
            
            // Intentamos conectar
            con = DriverManager.getConnection(URL, USER, PASSWORD);
            System.out.println("¡Conexión establecida con éxito!");
            
        } catch (ClassNotFoundException e) {
            System.out.println("Error: No se encuentra el Driver.");
            e.printStackTrace();
        } catch (SQLException e) {
            System.out.println("Error de SQL: Revisa si tu MySQL está encendido o la contraseña está mal.");
            e.printStackTrace();
        }
        return con;
    }
}