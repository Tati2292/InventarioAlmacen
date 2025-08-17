<%@page contentType="text/html; charset=UTF-8" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<% String ctx = request.getContextPath(); %>
<!DOCTYPE html><html lang="es"><head>
  <meta charset="UTF-8"><title>Producto - Formulario</title>
  <link rel="stylesheet" href="<%=ctx%>/assets/css/styles.css"></head>
<body class="home">
<header class="header"><div class="brand">Inventario Santa Sofía (AA2)</div></header>
<main class="card">
  <h2><c:choose><c:when test="${modo == 'editar'}">Editar</c:when><c:otherwise>Nuevo</c:otherwise></c:choose> producto</h2>
  <c:if test="${not empty error}"><p class="err">${error}</p></c:if>
  <form action="<%=ctx%>/producto" method="post" class="form-grid">
    <input type="hidden" name="idProducto" value="${producto.idProducto}"/>
    <label>Nombre</label><input type="text" name="nombre" value="${producto.nombre}" required/>
    <label>Descripción</label><textarea name="descripcion" rows="3">${producto.descripcion}</textarea>
    <label>Categoría</label>
    <select name="categoria" required>
      <c:set var="cat" value="${producto.categoria}"/>
      <option value="Herramienta" ${cat=='Herramienta'?'selected':''}>Herramienta</option>
      <option value="Material" ${cat=='Material'?'selected':''}>Material</option>
      <option value="Maquinaria" ${cat=='Maquinaria'?'selected':''}>Maquinaria</option>
    </select>
    <label>Precio</label><input type="number" step="0.01" name="precio" value="${producto.precio}" required/>
    <label>Stock</label><input type="number" name="stock" value="${producto.stock}" required/>
    <div></div><div>
      <button class="btn" type="submit">Guardar</button>
      <a class="btn outline" href="<%=ctx%>/producto?accion=listar">Cancelar</a>
    </div>
  </form>
</main></body></html>
