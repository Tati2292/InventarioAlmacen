# GA7-220501096-AA2-EV01 – CRUD JDBC (JSP + Servlets)
Proyecto con CRUD completo de **Productos** usando **JSP + Servlets** y **JDBC** con MySQL.

## Ejecutar
1) Crear BD `Santa_Sofia` y ejecutar `db/db_productos.sql`.
2) Editar credenciales en `src/main/resources/db.properties`.
3) `mvn -U clean package` y desplegar en Tomcat 9.
4) Abrir: `http://localhost:8080/InventarioAA2_CRUD_JDBC/`

## Rutas
- Listar: `/producto?accion=listar`
- Crear: `/producto?accion=nuevo` (POST `/producto`)
- Editar: `/producto?accion=editar&id=...` (POST `/producto`)
- Eliminar: `/producto?accion=eliminar&id=...`

## Enlace al repositorio
Pega aquí tu repo (GitHub): https://github.com/Tati2292/InventarioWeb_SantaSofia2
