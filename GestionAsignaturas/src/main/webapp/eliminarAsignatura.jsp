<%-- 
    Document   : eliminarAsignatura
    Created on : 28 ene 2026, 22:51:34
    Author     : crist
--%>

<%@ page import="dao.AsignaturaDAO" %>
<%
    // 1. Recibimos el ID de la asignatura a borrar
    try {
        int id = Integer.parseInt(request.getParameter("id"));
        
        // 2. Llamamos al DAO para que la elimine de la base de datos
        AsignaturaDAO dao = new AsignaturaDAO();
        dao.eliminarAsignatura(id);
        
    } catch (Exception e) {
        e.printStackTrace();
    }
    
    // 3. Pase lo que pase, volvemos a la lista principal
    response.sendRedirect("asignaturas.jsp");
%>