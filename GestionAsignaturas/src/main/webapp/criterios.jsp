<%@page import="dao.CriterioEvaluacionDAO"%>
<%@page import="model.CriterioEvaluacion"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Gestión de Criterios</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <%
        // 1. Recogemos el ID del RA
        String idRAStr = request.getParameter("idRA");
        int idRA = 0;
        if(idRAStr != null) idRA = Integer.parseInt(idRAStr);

        CriterioEvaluacionDAO dao = new CriterioEvaluacionDAO();

        // 2. Insertar (si se envió el formulario)
        String nuevaDesc = request.getParameter("descripcion");
        if (nuevaDesc != null && !nuevaDesc.isEmpty()) {
            CriterioEvaluacion nuevo = new CriterioEvaluacion(0, nuevaDesc, idRA);
            dao.insertarCriterio(nuevo);
        }

        // 3. Eliminar (si se pulsó borrar)
        String idBorrar = request.getParameter("borrarId");
        if(idBorrar != null) {
            dao.eliminarCriterio(Integer.parseInt(idBorrar));
        }

        // 4. Listar
        List<CriterioEvaluacion> lista = dao.listarPorRA(idRA);
    %>

    <div class="container mt-5">
        <h2>Criterios de Evaluación (RA ID: <%= idRA %>)</h2>
        
        <a href="javascript:history.back()" class="btn btn-secondary mb-3">Volver a Resultados</a>

        <div class="card p-3 mb-4">
            <form action="criterios.jsp" method="post">
                <input type="hidden" name="idRA" value="<%= idRA %>">
                <div class="input-group">
                    <input type="text" name="descripcion" class="form-control" placeholder="Descripción del Criterio (Ej: a) Identifica la sintaxis...)" required>
                    <button type="submit" class="btn btn-success">Añadir Criterio</button>
                </div>
            </form>
        </div>

        <table class="table table-striped">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Descripción</th>
                    <th>Acciones</th>
                </tr>
            </thead>
            <tbody>
                <% for (CriterioEvaluacion c : lista) { %>
                <tr>
                    <td><%= c.getId() %></td>
                    <td><%= c.getDescripcion() %></td>
                    <td>
                        <a href="criterios.jsp?idRA=<%= idRA %>&borrarId=<%= c.getId() %>" class="btn btn-danger btn-sm">Eliminar</a>
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>
</body>
</html>