<%-- 
    Document   : guardarAsignatura
    Created on : 28 ene 2026, 22:37:30
    Author     : crist
--%>

<%@ page import="dao.AsignaturaDAO, model.Asignatura" %>
<%
    // 1. Recibimos los datos que nos envía el formulario
    String nombre = request.getParameter("nombre");
    String codigo = request.getParameter("codigo");
    
    // 2. Creamos el objeto Asignatura con esos datos
    // (El ID lo ponemos a 0 o null porque la base de datos lo genera sola)
    Asignatura nueva = new Asignatura(0, nombre, codigo);
    
    // 3. Llamamos al DAO para que lo guarde
    AsignaturaDAO dao = new AsignaturaDAO();
    dao.insertarAsignatura(nueva);
    
    // 4. Cuando termine, volvemos automáticamente a la lista
    response.sendRedirect("asignaturas.jsp");
%>
