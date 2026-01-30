package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import model.CriterioEvaluacion;
import util.Database;

public class CriterioEvaluacionDAO {

    // Listar Criterios de un RA específico
    public List<CriterioEvaluacion> listarPorRA(int idRA) {
        List<CriterioEvaluacion> lista = new ArrayList<>();
        String sql = "SELECT * FROM criterios_evaluacion WHERE ra_id = ?";
        
        try (Connection con = Database.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setInt(1, idRA);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                lista.add(new CriterioEvaluacion(
                    rs.getInt("id"),
                    rs.getString("descripcion"),
                    rs.getInt("ra_id")
                ));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return lista;
    }

    // Insertar Criterio
    public void insertarCriterio(CriterioEvaluacion cri) {
        String sql = "INSERT INTO criterios_evaluacion (descripcion, ra_id) VALUES (?, ?)";
        try (Connection con = Database.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setString(1, cri.getDescripcion());
            ps.setInt(2, cri.getRaId());
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // Eliminar Criterio
    public void eliminarCriterio(int id) {
        try (Connection con = Database.getConnection();
             PreparedStatement ps = con.prepareStatement("DELETE FROM criterios_evaluacion WHERE id=?")) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
