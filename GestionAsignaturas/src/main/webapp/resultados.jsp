<%@page import="dao.ResultadoAprendizajeDAO, model.ResultadoAprendizaje, java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <title>Resultados de Aprendizaje</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    
    <style>
        body { font-family: 'Poppins', sans-serif; background-color: #f8f9fc; }
        .header-bg { background: #2c3e50; padding: 3rem 0 5rem; margin-bottom: -3rem; color: white; border-radius: 0 0 30px 30px; }
        .glass-card { background: white; border: none; border-radius: 15px; box-shadow: 0 10px 30px rgba(0,0,0,0.05); }
        .form-card { background: #ffffff; border-radius: 15px; box-shadow: 0 10px 25px rgba(0,0,0,0.05); padding: 2rem; position: sticky; top: 20px; }
        .list-group-item { border: none; padding: 1.2rem; margin-bottom: 0.5rem; background: white; border-radius: 10px !important; box-shadow: 0 2px 5px rgba(0,0,0,0.02); transition: 0.2s; }
        .list-group-item:hover { transform: translateX(5px); box-shadow: 0 5px 15px rgba(0,0,0,0.05); border-left: 4px solid #3498db; }
        .btn-add { background: #3498db; color: white; border: none; border-radius: 10px; padding: 12px; width: 100%; font-weight: 600; transition: 0.3s; }
        .btn-add:hover { background: #2980b9; }
    </style>
</head>
<body>
    <%
        // Lógica Java intacta
        String idAsigStr = request.getParameter("idAsig");
        int idAsig = (idAsigStr != null) ? Integer.parseInt(idAsigStr) : 0;
        ResultadoAprendizajeDAO dao = new ResultadoAprendizajeDAO();
        
        String nuevaDesc = request.getParameter("descripcion");
        if (nuevaDesc != null && !nuevaDesc.isEmpty()) dao.insertarRA(new ResultadoAprendizaje(0, nuevaDesc, idAsig));
        
        String idBorrar = request.getParameter("borrarId");
        if(idBorrar != null) dao.eliminarRA(Integer.parseInt(idBorrar));

        List<ResultadoAprendizaje> lista = dao.listarPorAsignatura(idAsig);
    %>

    <div class="header-bg text-center shadow">
        <h2 class="fw-bold">Resultados de Aprendizaje</h2>
        <p class="opacity-75">Asignatura ID: #<%= idAsig %></p>
        <a href="asignaturas.jsp" class="btn btn-light btn-sm rounded-pill px-4 mt-2 fw-bold text-dark">
            <i class="bi bi-arrow-left me-2"></i>Volver al Panel
        </a>
    </div>

    <div class="container" style="margin-top: -20px;">
        <div class="row">
            <div class="col-md-4 mb-4">
                <div class="form-card">
                    <h5 class="fw-bold mb-3 text-secondary"><i class="bi bi-plus-circle me-2"></i>Nuevo Resultado</h5>
                    <form action="resultados.jsp" method="post">
                        <input type="hidden" name="idAsig" value="<%= idAsig %>">
                        <div class="form-floating mb-3">
                            <textarea class="form-control" placeholder="Desc" id="floatingText" name="descripcion" style="height: 120px" required></textarea>
                            <label for="floatingText">Descripción del RA...</label>
                        </div>
                        <button type="submit" class="btn btn-add shadow-sm">
                            Guardar RA <i class="bi bi-check-lg ms-1"></i>
                        </button>
                    </form>
                </div>
            </div>

            <div class="col-md-8">
                <div class="glass-card p-4">
                    <h5 class="fw-bold mb-4 text-secondary ps-2">Lista Actual (<%= lista.size() %>)</h5>
                    <div class="list-group">
                        <% for (ResultadoAprendizaje ra : lista) { %>
                        <div class="list-group-item d-flex justify-content-between align-items-center">
                            <div class="d-flex align-items-center">
                                <div class="bg-light rounded-circle p-2 me-3 text-primary">
                                    <i class="bi bi-bookmark-check-fill"></i>
                                </div>
                                <span><%= ra.getDescripcion() %></span>
                            </div>
                            <div class="btn-group">
                                <a href="criterios.jsp?idRA=<%= ra.getId() %>" class="btn btn-outline-info btn-sm rounded-start">Criterios</a>
                                <a href="resultados.jsp?idAsig=<%= idAsig %>&borrarId=<%= ra.getId() %>" class="btn btn-outline-danger btn-sm rounded-end"><i class="bi bi-x-lg"></i></a>
                            </div>
                        </div>
                        <% } if(lista.isEmpty()) { %>
                            <div class="text-center py-5 text-muted opacity-50">
                                <i class="bi bi-inbox fs-1"></i><br>Aún no has creado RAs.
                            </div>
                        <% } %>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>