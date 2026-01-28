package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import model.Asignatura;
import util.Database;   // Tu clase se llama Database

public class AsignaturaDAO {

    // Método para LISTAR
    public List<Asignatura> listarAsignaturas() {
        List<Asignatura> asignaturas = new ArrayList<>();
        
        try (Connection con = Database.getConnection();
             PreparedStatement ps = con.prepareStatement("SELECT * FROM asignaturas");
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                asignaturas.add(new Asignatura(
                    rs.getInt("id"), 
                    rs.getString("nombre"),
                    rs.getString("codigo")
                ));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return asignaturas;
    }

    // Método para INSERTAR
    public void insertarAsignatura(Asignatura asignatura) {
        String sql = "INSERT INTO asignaturas (nombre, codigo) VALUES (?, ?)";
        
        try (Connection con = Database.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setString(1, asignatura.getNombre());
            ps.setString(2, asignatura.getCodigo());
            ps.executeUpdate();
            
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    
    // 1. Método para buscar por ID (CORREGIDO: Ahora usa Database.getConnection)
    public Asignatura obtenerPorId(int id) {
        Asignatura asig = null;
        // Usamos try-with-resources para que se cierre sola la conexión
        try (Connection con = Database.getConnection();
             PreparedStatement ps = con.prepareStatement("SELECT * FROM asignaturas WHERE id = ?")) {
            
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    asig = new Asignatura(rs.getInt("id"), rs.getString("nombre"), rs.getString("codigo"));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return asig;
    }

    // 2. Método para ACTUALIZAR (CORREGIDO: Ahora usa Database.getConnection)
    public boolean actualizarAsignatura(Asignatura a) {
        boolean actualizado = false;
        String sql = "UPDATE asignaturas SET nombre=?, codigo=? WHERE id=?";
        
        try (Connection con = Database.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setString(1, a.getNombre());
            ps.setString(2, a.getCodigo());
            ps.setInt(3, a.getId());
            
            ps.executeUpdate();
            actualizado = true;
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        return actualizado;
    }
    
    // 3. Método para ELIMINAR
    public void eliminarAsignatura(int id) {
        try (Connection con = Database.getConnection();
             PreparedStatement ps = con.prepareStatement("DELETE FROM asignaturas WHERE id=?")) {
            
            ps.setInt(1, id);
            ps.executeUpdate();
            
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}