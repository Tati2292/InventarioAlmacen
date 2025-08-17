<%@page contentType="text/html; charset=UTF-8" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<% String ctx = request.getContextPath(); %>
<!DOCTYPE html><html lang="es"><head>
  <meta charset="UTF-8"><title>Productos - Lista</title>
  <link rel="stylesheet" href="<%=ctx%>/assets/css/styles.css"></head>
<body class="home">
<header class="header"><div class="brand">Inventario Santa Sofía (AA2)</div></header>
<main class="card">
  <h2>Productos</h2>
  <c:if test="${not empty error}"><p class="err">${error}</p></c:if>
  <p><a class="btn" href="<%=ctx%>/producto?accion=nuevo">Nuevo producto</a></p>
  <table class="table">
    <thead><tr><th>ID</th><th>Nombre</th><th>Categoría</th><th>Precio</th><th>Stock</th><th>Acciones</th></tr></thead>
    <tbody>
      <c:forEach var="p" items="${productos}">
        <tr>
          <td>${p.idProducto}</td><td>${p.nombre}</td><td>${p.categoria}</td><td>${p.precio}</td><td>${p.stock}</td>
          <td>
            <a class="btn small" href="<%=ctx%>/producto?accion=editar&id=${p.idProducto}">Editar</a>
            <a class="btn danger small" href="<%=ctx%>/producto?accion=eliminar&id=${p.idProducto}" onclick="return confirm('¿Eliminar producto?')">Eliminar</a>
          </td>
        </tr>
      </c:forEach>
    </tbody>
  </table>
</main></body></html>
