<%-- 
    Document   : asignaturas
    Created on : 28 ene 2026, 21:04:33
    Author     : crist
--%>

<%@ page import="dao.AsignaturaDAO, java.util.List, model.Asignatura" %>
<%
    // Código Java para pedir los datos
    AsignaturaDAO dao = new AsignaturaDAO();
    List<Asignatura> asignaturas = dao.listarAsignaturas();
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Gestión de Asignaturas</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-5">
        <h1>Gestión de Asignaturas</h1>
        
        <table class="table table-bordered table-striped">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Nombre</th>
                    <th>Código</th>
                    <th>Acciones</th>
                </tr>
            </thead>
            <tbody>
                <%
                // Bucle para recorrer la lista que nos dio el DAO
                if (asignaturas != null) {
                    for (Asignatura asignatura : asignaturas) {
                %>
                <tr>
                    <td><%= asignatura.getId() %></td>
                    <td><%= asignatura.getNombre() %></td>
                    <td><%= asignatura.getCodigo() %></td>
                    
                    <td>
                        <a href="resultados.jsp?idAsig=<%= asignatura.getId() %>" class="btn btn-info btn-sm">Gestionar RA</a>
                        
                        <a href="editarAsignatura.jsp?id=<%= asignatura.getId() %>" class="btn btn-warning btn-sm">Editar</a>
                        <a href="eliminarAsignatura.jsp?id=<%= asignatura.getId() %>" class="btn btn-danger btn-sm">Eliminar</a>
                    </td>
                    </tr>
                <%
                    }
                }
                %>
            </tbody>
        </table>
        
        <a href="nuevaAsignatura.jsp" class="btn btn-primary">Nueva Asignatura</a>
    </div>
</body>
</html>