<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Buscar Medicamentos</title>
</head>
<body>
<h2>Buscar medicamentos</h2>

<form action="resultadoMedicamentos.jsp" method="get">
    <label>Especialidad: </label>
    <select name="especialidad">
        <%
            Class.forName("com.mysql.cj.jdbc.Driver");
            String url = "jdbc:mysql://localhost:3306/FarmaciaDB?useUnicode=true&characterEncoding=UTF-8";
            try (Connection con = DriverManager.getConnection(url,"root","");
                 Statement st = con.createStatement();
                 ResultSet rs = st.executeQuery("SELECT CodEspec, descripcionEsp FROM Especialidad")) {
                while (rs.next()) {
        %>
        <option value="<%= rs.getInt("CodEspec") %>"><%= rs.getString("descripcionEsp") %></option>
        <%
                }
            }
        %>
    </select>
    <button type="submit" name="accion" value="filtroEspecialidad">Buscar</button>
    <br><br>

    <label>Tipo de Medicamento: </label>
    <select name="tipo">
        <%
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection con = DriverManager.getConnection(url,"root","");
                 Statement st = con.createStatement();
                 ResultSet rs = st.executeQuery("SELECT CodTipoMed, descripcion FROM TipoMedic")) {
                while (rs.next()) {
        %>
        <option value="<%= rs.getInt("CodTipoMed") %>"><%= rs.getString("descripcion") %></option>
        <%
                }
            }
        %>
    </select>
    <button type="submit" name="accion" value="filtroTipo">Buscar</button>
</form>

<br>
<a href="resultadoMedicamentos.jsp">Ver todos los medicamentos</a>

</body>
</html>