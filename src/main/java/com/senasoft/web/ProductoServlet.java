package com.senasoft.web;

import com.senasoft.dao.ProductoDAO;
import com.senasoft.model.Producto;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.SQLException;
import java.util.List;

/** Servlet controlador del CRUD de Producto (JSP + Servlets + JDBC) */
@WebServlet(name="ProductoServlet", urlPatterns={"/producto"})
public class ProductoServlet extends HttpServlet {
    private final ProductoDAO dao = new ProductoDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String accion = request.getParameter("accion");
        if (accion == null) accion = "listar";
        try {
            switch (accion) {
                case "nuevo":
                    request.setAttribute("producto", new Producto());
                    request.setAttribute("modo", "crear");
                    request.getRequestDispatcher("/views/producto-form.jsp").forward(request, response);
                    break;
                case "editar":
                    int idE = Integer.parseInt(request.getParameter("id"));
                    Producto pe = dao.buscarPorId(idE);
                    if (pe == null) throw new IllegalArgumentException("Producto no encontrado");
                    request.setAttribute("producto", pe);
                    request.setAttribute("modo", "editar");
                    request.getRequestDispatcher("/views/producto-form.jsp").forward(request, response);
                    break;
                case "eliminar":
                    int idD = Integer.parseInt(request.getParameter("id"));
                    dao.eliminar(idD);
                    response.sendRedirect(request.getContextPath()+"/producto?accion=listar");
                    break;
                case "listar":
                default:
                    List<Producto> list = dao.listar();
                    request.setAttribute("productos", list);
                    request.getRequestDispatcher("/views/producto-lista.jsp").forward(request, response);
            }
        } catch (Exception e) {
            request.setAttribute("error", e.getMessage());
            request.getRequestDispatcher("/views/producto-lista.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            request.setCharacterEncoding("UTF-8");
            String idStr = request.getParameter("idProducto");
            String nombre = request.getParameter("nombre");
            String descripcion = request.getParameter("descripcion");
            String categoria = request.getParameter("categoria");
            String precioStr = request.getParameter("precio");
            String stockStr = request.getParameter("stock");

            if (nombre == null || nombre.isBlank() ||
                categoria == null || categoria.isBlank() ||
                precioStr == null || !precioStr.matches("\\d+(?:\\.\\d+)?") ||
                stockStr == null || !stockStr.matches("\\d+")) {
                throw new IllegalArgumentException("Datos inválidos. Verifique los campos.");
            }

            Producto p = new Producto();
            p.setNombre(nombre.trim());
            p.setDescripcion(descripcion != null ? descripcion.trim() : "");
            p.setCategoria(categoria);
            p.setPrecio(new BigDecimal(precioStr));
            p.setStock(Integer.parseInt(stockStr));

            if (idStr == null || idStr.isBlank()) {
                dao.insertar(p);
            } else {
                p.setIdProducto(Integer.parseInt(idStr));
                dao.actualizar(p);
            }
            response.sendRedirect(request.getContextPath()+"/producto?accion=listar");
        } catch (SQLException ex) {
            request.setAttribute("error", "Error JDBC: " + ex.getMessage());
            request.getRequestDispatcher("/views/producto-form.jsp").forward(request, response);
        } catch (Exception ex) {
            request.setAttribute("error", "Validación: " + ex.getMessage());
            request.getRequestDispatcher("/views/producto-form.jsp").forward(request, response);
        }
    }
}
