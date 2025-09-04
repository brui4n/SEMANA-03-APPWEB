<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<html>
<head>
    <title>Resultado Medicamentos</title>
</head>
<body>
<h2>Resultados</h2>

<table border="1">
    <tr>
        <th>Medicamento</th>
        <th>Especialidad / Tipo</th>
    </tr>

    <%
        String url = "jdbc:mysql://localhost:3306/FarmaciaDB?useUnicode=true&characterEncoding=UTF-8";
        String user = "root";
        String pass = "";

        String accion = request.getParameter("accion");
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection con = DriverManager.getConnection(url, user, pass)) {

                if ("filtroEspecialidad".equals(accion)) {
                    // PreparedStatement: filtrar por especialidad
                    String sql = "SELECT m.descripcionMed, e.descripcionEsp " +
                            "FROM Medicamento m " +
                            "JOIN Especialidad e ON m.CodEspec = e.CodEspec " +
                            "WHERE m.CodEspec = ?";
                    PreparedStatement ps = con.prepareStatement(sql);
                    ps.setInt(1, Integer.parseInt(request.getParameter("especialidad")));
                    ResultSet rs = ps.executeQuery();

                    while (rs.next()) {
    %>
    <tr>
        <td><%= rs.getString("descripcionMed") %></td>
        <td><%= rs.getString("descripcionEsp") %></td>
    </tr>
    <%
        }

    } else if ("filtroTipo".equals(accion)) {
        // CallableStatement: filtrar por tipo usando SP
        CallableStatement cs = con.prepareCall("{CALL BuscarMedicamentosPorTipo(?)}");
        cs.setInt(1, Integer.parseInt(request.getParameter("tipo")));
        ResultSet rs = cs.executeQuery();

        while (rs.next()) {
    %>
    <tr>
        <td><%= rs.getString("descripcionMed") %></td>
        <td><%= rs.getString("tipo") %> / <%= rs.getString("especialidad") %></td>
    </tr>
    <%
        }

    } else {
        // Statement: listar todos
        Statement st = con.createStatement();
        ResultSet rs = st.executeQuery("SELECT descripcionMed FROM Medicamento");

        while (rs.next()) {
    %>
    <tr>
        <td><%= rs.getString("descripcionMed") %></td>
        <td>-</td>
    </tr>
    <%
                }
            }
        }
    } catch (Exception e) {
    %>
    <tr><td colspan="2">Error: <%= e.getMessage() %></td></tr>
    <%
        }
    %>
</table>

<br>
<a href="buscarMedicamentos.jsp">Volver a buscar</a>
</body>
</html>