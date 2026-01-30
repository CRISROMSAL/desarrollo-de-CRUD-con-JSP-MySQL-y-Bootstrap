<%-- 
    Document   : resultados.jsp
    Created on : 30 ene 2026, 11:40:42
    Author     : DAW2
--%>

<%@page import="dao.ResultadoAprendizajeDAO"%>
<%@page import="model.ResultadoAprendizaje"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Gestión de RA</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <%
        // 1. Recogemos el ID de la asignatura que viene del botón anterior
        String idAsigStr = request.getParameter("idAsig");
        int idAsig = 0;
        if(idAsigStr != null) idAsig = Integer.parseInt(idAsigStr);

        // 2. Lógica para INSERTAR (si se envió el formulario)
        String nuevaDesc = request.getParameter("descripcion");
        ResultadoAprendizajeDAO dao = new ResultadoAprendizajeDAO();
        
        if (nuevaDesc != null && !nuevaDesc.isEmpty()) {
            ResultadoAprendizaje nuevoRA = new ResultadoAprendizaje(0, nuevaDesc, idAsig);
            dao.insertarRA(nuevoRA);
        }

        // 3. Lógica para ELIMINAR
        String idBorrar = request.getParameter("borrarId");
        if(idBorrar != null) {
            dao.eliminarRA(Integer.parseInt(idBorrar));
        }

        // 4. Listamos SOLO los RAs de esta asignatura
        List<ResultadoAprendizaje> lista = dao.listarPorAsignatura(idAsig);
    %>

    <div class="container mt-5">
        <h2>Resultados de Aprendizaje (Asignatura ID: <%= idAsig %>)</h2>
        <a href="asignaturas.jsp" class="btn btn-secondary mb-3">Volver a Asignaturas</a>

        <div class="card p-3 mb-4">
            <form action="resultados.jsp" method="post">
                <input type="hidden" name="idAsig" value="<%= idAsig %>">
                <div class="input-group">
                    <input type="text" name="descripcion" class="form-control" placeholder="Descripción del RA (Ej: RA1. Configura sistemas...)" required>
                    <button type="submit" class="btn btn-success">Añadir RA</button>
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
                <% for (ResultadoAprendizaje ra : lista) { %>
                <tr>
                    <td><%= ra.getId() %></td>
                    <td><%= ra.getDescripcion() %></td>
                    <td>
                        <a href="criterios.jsp?idRA=<%= ra.getId() %>" class="btn btn-primary btn-sm">Ver Criterios</a>
                        
                        <a href="resultados.jsp?idAsig=<%= idAsig %>&borrarId=<%= ra.getId() %>" class="btn btn-danger btn-sm">Eliminar</a>
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>
</body>
</html>
