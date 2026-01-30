package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import model.ResultadoAprendizaje;
import util.Database;

public class ResultadoAprendizajeDAO {

    // Listar RAs de una asignatura específica
    public List<ResultadoAprendizaje> listarPorAsignatura(int idAsignatura) {
        List<ResultadoAprendizaje> lista = new ArrayList<>();
        String sql = "SELECT * FROM resultados_aprendizaje WHERE asignatura_id = ?";
        
        try (Connection con = Database.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setInt(1, idAsignatura);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                lista.add(new ResultadoAprendizaje(
                    rs.getInt("id"),
                    rs.getString("descripcion"),
                    rs.getInt("asignatura_id")
                ));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return lista;
    }

    // Insertar un nuevo RA
    public void insertarRA(ResultadoAprendizaje ra) {
        String sql = "INSERT INTO resultados_aprendizaje (descripcion, asignatura_id) VALUES (?, ?)";
        try (Connection con = Database.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setString(1, ra.getDescripcion());
            ps.setInt(2, ra.getAsignaturaId());
            ps.executeUpdate();
            
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // Eliminar RA
    public void eliminarRA(int id) {
        try (Connection con = Database.getConnection();
             PreparedStatement ps = con.prepareStatement("DELETE FROM resultados_aprendizaje WHERE id=?")) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
