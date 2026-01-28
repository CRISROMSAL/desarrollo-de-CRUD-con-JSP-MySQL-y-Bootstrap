<%-- 
    Document   : actualizarAsignatura
    Created on : 28 ene 2026, 22:48:27
    Author     : crist
--%>

<%@ page import="dao.AsignaturaDAO, model.Asignatura" %>
<%
    // 1. Recibimos todos los datos (incluido el ID oculto)
    int id = Integer.parseInt(request.getParameter("id"));
    String nombre = request.getParameter("nombre");
    String codigo = request.getParameter("codigo");
    
    // 2. Empaquetamos todo en un objeto
    Asignatura asig = new Asignatura(id, nombre, codigo);
    
    // 3. Llamamos al método actualizar del DAO
    AsignaturaDAO dao = new AsignaturaDAO();
    dao.actualizarAsignatura(asig);
    
    // 4. Volvemos a la lista
    response.sendRedirect("asignaturas.jsp");
%>
