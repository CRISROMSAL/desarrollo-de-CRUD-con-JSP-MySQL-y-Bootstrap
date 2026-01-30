<%@page import="dao.CriterioEvaluacionDAO, model.CriterioEvaluacion, java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <title>Criterios de Evaluación</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    
    <style>
        body { font-family: 'Poppins', sans-serif; background-color: #f0fdf4; /* Verde muy suave */ }
        .header-bg { background: linear-gradient(135deg, #10b981 0%, #059669 100%); padding: 2rem 0 4rem; margin-bottom: -3rem; color: white; border-radius: 0 0 30px 30px; }
        .glass-card { background: white; border: none; border-radius: 15px; box-shadow: 0 10px 30px rgba(0,0,0,0.06); }
        .btn-green { background: #10b981; color: white; border: none; border-radius: 10px; padding: 10px; width: 100%; font-weight: 600; transition: 0.3s; }
        .btn-green:hover { background: #059669; transform: translateY(-2px); box-shadow: 0 5px 15px rgba(16, 185, 129, 0.3); }
        .criterion-item { border-left: 4px solid #d1fae5; transition: 0.2s; }
        .criterion-item:hover { border-left: 4px solid #10b981; background: #f9fafb; }
    </style>
</head>
<body>
    <%
        // Lógica Java intacta
        String idRAStr = request.getParameter("idRA");
        int idRA = (idRAStr != null) ? Integer.parseInt(idRAStr) : 0;
        CriterioEvaluacionDAO dao = new CriterioEvaluacionDAO();

        String nuevaDesc = request.getParameter("descripcion");
        if (nuevaDesc != null && !nuevaDesc.isEmpty()) dao.insertarCriterio(new CriterioEvaluacion(0, nuevaDesc, idRA));
        
        String idBorrar = request.getParameter("borrarId");
        if(idBorrar != null) dao.eliminarCriterio(Integer.parseInt(idBorrar));

        List<CriterioEvaluacion> lista = dao.listarPorRA(idRA);
    %>

    <div class="header-bg text-center shadow">
        <h3 class="fw-bold"><i class="bi bi-check2-all me-2"></i>Criterios de Evaluación</h3>
        <p class="opacity-75">Vinculados al RA #<%= idRA %></p>
        <a href="javascript:history.back()" class="btn btn-outline-light btn-sm rounded-pill px-4 fw-bold">
            <i class="bi bi-arrow-counterclockwise me-2"></i>Volver a RAs
        </a>
    </div>

    <div class="container" style="margin-top: -30px;">
        <div class="row justify-content-center">
            <div class="col-md-10">
                <div class="glass-card p-4 mb-4">
                    <form action="criterios.jsp" method="post" class="row g-2 align-items-center mb-4 pb-4 border-bottom">
                        <input type="hidden" name="idRA" value="<%= idRA %>">
                        <div class="col-md-9">
                            <div class="input-group">
                                <span class="input-group-text bg-white border-end-0"><i class="bi bi-pencil text-success"></i></span>
                                <input type="text" name="descripcion" class="form-control border-start-0 ps-0" placeholder="Escribe un criterio nuevo (Ej: Identifica correctamente...)" required>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <button type="submit" class="btn btn-green w-100">Añadir</button>
                        </div>
                    </form>

                    <h6 class="text-uppercase text-muted small fw-bold mb-3 ps-2">Listado de Criterios</h6>
                    <div class="table-responsive">
                        <table class="table table-hover align-middle">
                            <tbody>
                                <% for (CriterioEvaluacion c : lista) { %>
                                <tr class="criterion-item">
                                    <td class="ps-3"><i class="bi bi-dot text-success fs-4 align-middle"></i> <%= c.getDescripcion() %></td>
                                    <td class="text-end" style="width: 80px;">
                                        <a href="criterios.jsp?idRA=<%= idRA %>&borrarId=<%= c.getId() %>" class="btn btn-sm text-danger opacity-50 hover-opacity-100">
                                            <i class="bi bi-trash-fill fs-5"></i>
                                        </a>
                                    </td>
                                </tr>
                                <% } if(lista.isEmpty()) { %>
                                <tr><td colspan="2" class="text-center text-muted py-4 small">No hay criterios definidos.</td></tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>