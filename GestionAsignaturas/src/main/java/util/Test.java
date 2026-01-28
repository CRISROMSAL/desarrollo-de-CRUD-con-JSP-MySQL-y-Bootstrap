package util;

import dao.AsignaturaDAO;
import java.util.List;
import model.Asignatura;

public class Test {
    public static void main(String[] args) {
        System.out.println("--- Probando Listado de Asignaturas ---");
        
        AsignaturaDAO dao = new AsignaturaDAO();
        
        // CAMBIO: Ahora usamos el nombre que puso tu profesor "listarAsignaturas"
        List<Asignatura> lista = dao.listarAsignaturas();
        
        for (Asignatura a : lista) {
            System.out.println("ID: " + a.getId());
            System.out.println("Nombre: " + a.getNombre());
            System.out.println("Código: " + a.getCodigo());
            System.out.println("-----------------------------");
        }
    }
}