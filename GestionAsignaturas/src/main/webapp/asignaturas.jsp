<%@page import="dao.AsignaturaDAO, java.util.List, model.Asignatura"%>
<%
    AsignaturaDAO dao = new AsignaturaDAO();
    List<Asignatura> asignaturas = dao.listarAsignaturas();
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Panel Académico</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    
    <style>
        body { font-family: 'Poppins', sans-serif; background-color: #f0f2f5; color: #333; }
        .navbar-custom { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 1rem 0; box-shadow: 0 4px 15px rgba(0,0,0,0.1); }
        .main-card { border: none; border-radius: 20px; box-shadow: 0 10px 40px rgba(0,0,0,0.08); overflow: hidden; background: white; }
        .btn-gradient { background: linear-gradient(90deg, #667eea 0%, #764ba2 100%); color: white; border: none; border-radius: 50px; padding: 10px 25px; transition: 0.3s; }
        .btn-gradient:hover { transform: translateY(-2px); box-shadow: 0 5px 15px rgba(118, 75, 162, 0.4); color: white; }
        .table-hover tbody tr:hover { background-color: #f8f9fa; transform: scale(1.005); transition: 0.2s; box-shadow: 0 2px 10px rgba(0,0,0,0.05); }
        .action-btn { border-radius: 10px; padding: 5px 12px; transition: 0.2s; }
        .badge-id { background: #e2e8f0; color: #475569; border-radius: 8px; padding: 5px 10px; font-weight: 600; }
        .page-header { margin-bottom: 2rem; }
    </style>
</head>
<body>
    <nav class="navbar navbar-dark navbar-custom mb-5">
        <div class="container">
            <span class="navbar-brand fs-4 fw-bold"><i class="bi bi-mortarboard-fill me-2"></i>Campus Manager</span>
            <span class="text-white opacity-75 small">Versión 2.0</span>
        </div>
    </nav>

    <div class="container">
        <div class="d-flex justify-content-between align-items-center page-header fade-in">
            <div>
                <h2 class="fw-bold text-dark mb-0">Asignaturas</h2>
                <p class="text-muted mb-0">Gestión del catálogo académico</p>
            </div>
            <a href="nuevaAsignatura.jsp" class="btn btn-gradient fw-bold">
                <i class="bi bi-plus-lg me-2"></i>Nueva Asignatura
            </a>
        </div>

        <div class="main-card p-4">
            <div class="table-responsive">
                <table class="table align-middle border-0">
                    <thead class="text-secondary small text-uppercase">
                        <tr>
                            <th class="ps-4">ID</th>
                            <th>Código</th>
                            <th>Nombre de la Asignatura</th>
                            <th class="text-end pe-4">Acciones</th>
                        </tr>
                    </thead>
                    <tbody class="border-top-0">
                        <% if (asignaturas != null && !asignaturas.isEmpty()) {
                            for (Asignatura asig : asignaturas) { %>
                        <tr class="bg-white">
                            <td class="ps-4"><span class="badge-id">#<%= asig.getId() %></span></td>
                            <td><span class="fw-bold text-primary"><%= asig.getCodigo() %></span></td>
                            <td class="fw-semibold text-dark"><%= asig.getNombre() %></td>
                            <td class="text-end pe-4">
                                <a href="resultados.jsp?idAsig=<%= asig.getId() %>" class="btn btn-outline-primary action-btn me-1" title="Ver RAs">
                                    <i class="bi bi-layers-fill"></i> RAs
                                </a>
                                <a href="editarAsignatura.jsp?id=<%= asig.getId() %>" class="btn btn-outline-warning action-btn me-1" title="Editar">
                                    <i class="bi bi-pencil-fill"></i>
                                </a>
                                <a href="eliminarAsignatura.jsp?id=<%= asig.getId() %>" class="btn btn-outline-danger action-btn" onclick="return confirm('¿Eliminar asignatura?');" title="Borrar">
                                    <i class="bi bi-trash3-fill"></i>
                                </a>
                            </td>
                        </tr>
                        <% } } else { %>
                            <tr><td colspan="4" class="text-center py-5 text-muted">No hay datos disponibles.</td></tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>