<%@page contentType="text/html; charset=UTF-8" %>
<% String ctx = request.getContextPath(); %>
<!DOCTYPE html><html lang="es"><head>
  <meta charset="UTF-8"/><title>Inventario AA2 - CRUD JDBC</title>
  <link rel="stylesheet" href="<%=ctx%>/assets/css/styles.css"/></head>
<body class="home">
<header class="header"><div class="brand">Inventario Santa Sofía (AA2)</div></header>
<main class="container">
  <h1 class="title">CRUD de Productos (JSP + Servlets + JDBC)</h1>
  <a class="btn" href="<%=ctx%>/producto?accion=listar">Ir a Productos</a>
</main></body></html>
