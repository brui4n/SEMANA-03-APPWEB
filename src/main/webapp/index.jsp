<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>JSP - Hello World</title>
</head>
<body>

<h1>Listado de cursos</h1>

<table border="1">
    <tr>
        <th>Codigo</th>
        <th>Nombre</th>
        <th>Creditos</th>
    </tr>

    <%
        String url = "jdbc:mysql://localhost:3306/escuela?useUnicode=true&characterEncoding=UTF-8";
        String username = "root";
        String password = "sonlol54";

        String query = "select * from curso";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection con = DriverManager.getConnection(url, username, password);
                 Statement stmt = con.createStatement();
                 ResultSet rs = stmt.executeQuery(query)) {

                while (rs.next()) {
                    String id = rs.getString("chrCurCodigo");
                    String name = rs.getString("vchCurNombre");
                    int credito = rs.getInt("intCurCreditos");
    %>
    <tr>
        <td><%= id %></td>
        <td><%= name %></td>
        <td><%= credito %></td>
    </tr>
    <%
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    %>

    <h2>Buscar Medicamentos</h2>
    <form action="resultadoMedicamentos.jsp" method="get">
        <label>Especialidad:</label>
        <input type="text" name="especialidad">
        <button type="submit" name="accion" value="filtroEspecialidad">Buscar</button>
        <br><br>
        <label>Tipo:</label>
        <input type="text" name="tipo">
        <button type="submit" name="accion" value="filtroTipo">Buscar</button>
    </form>

</table>
</body>
</html>