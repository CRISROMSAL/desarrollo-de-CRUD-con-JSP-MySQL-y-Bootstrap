<%-- 
    Document   : editarAsignatura
    Created on : 28 ene 2026, 22:47:30
    Author     : crist
--%>

<%@page import="model.Asignatura"%>
<%@page import="dao.AsignaturaDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Editar Asignatura</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <%
        // 1. Capturamos el ID que viene de la lista (ej: editarAsignatura.jsp?id=5)
        int id = Integer.parseInt(request.getParameter("id"));
        
        // 2. Buscamos los datos actuales de esa asignatura
        AsignaturaDAO dao = new AsignaturaDAO();
        Asignatura a = dao.obtenerPorId(id);
    %>
    
    <div class="container mt-5">
        <div class="card border-warning"> <div class="card-header bg-warning text-dark">
                <h3>Editar Asignatura</h3>
            </div>
            <div class="card-body">
                <form action="actualizarAsignatura.jsp" method="post">
                    
                    <input type="hidden" name="id" value="<%= a.getId() %>">
                    
                    <div class="mb-3">
                        <label class="form-label">Nombre</label>
                        <input type="text" class="form-control" name="nombre" value="<%= a.getNombre() %>" required>
                    </div>
                    
                    <div class="mb-3">
                        <label class="form-label">Código</label>
                        <input type="text" class="form-control" name="codigo" value="<%= a.getCodigo() %>" required>
                    </div>
                    
                    <button type="submit" class="btn btn-warning">Actualizar</button>
                    <a href="asignaturas.jsp" class="btn btn-secondary">Cancelar</a>
                </form>
            </div>
        </div>
    </div>
</body>
</html>
