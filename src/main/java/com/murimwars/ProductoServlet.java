
package com.murimwars;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/ProductoServlet")
public class ProductoServlet extends HttpServlet {

    private static final List<String> productos = new ArrayList<>();

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String nombre = request.getParameter("nombre");
        String descripcion = request.getParameter("descripcion");
        String precio = request.getParameter("precio");
        String stock = request.getParameter("stock");
        String idCategoria = request.getParameter("id_categoria");

       productos.add(nombre + " | " + descripcion
        + " | Precio: " + precio
        + " | Stock: " + stock
        + " | Categoría: " + idCategoria);

        response.sendRedirect(
                request.getContextPath() + "/ProductoServlet");
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");

        PrintWriter out = response.getWriter();

        out.println("<html><head><title>Productos Murim Wars</title></head><body>");
        out.println("<h1>Productos registrados - Murim Wars</h1>");
        out.println("<ul>");

        for (String producto : productos) {
            out.println("<li>" + producto + "</li>");
        }

        out.println("</ul>");
        out.println("<a href='productos.jsp'>Volver a productos</a>");
        out.println("</body></html>");
    }
}