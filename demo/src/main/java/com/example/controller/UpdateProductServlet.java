package com.example.controller;

import com.example.dao.ProductDAO;
import com.example.model.Product;

import java.io.IOException;
import java.math.BigDecimal;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/update-product")
public class UpdateProductServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        Product p = new Product();

        p.setId(Integer.parseInt(request.getParameter("id")));
        p.setName(request.getParameter("name"));
        p.setCategory(request.getParameter("category"));
        p.setMaterial(request.getParameter("material"));
        p.setGiaNhap(parseMoney(request.getParameter("giaNhap")));
        p.setGiaBan(parseMoney(request.getParameter("giaBan")));
        p.setQuantity(Integer.parseInt(request.getParameter("quantity")));
        p.setDescription(request.getParameter("description"));

        ProductDAO dao = new ProductDAO();
        dao.updateProduct(p);

        response.sendRedirect("products");
    }

    private BigDecimal parseMoney(String value) {
        if (value == null) {
            return BigDecimal.ZERO;
        }

        String normalized = value.toUpperCase()
                .replace("VND", "")
                .replace(".", "")
                .replace(" ", "")
                .replace(",", ".")
                .replaceAll("[^0-9.\\-]", "");

        if (normalized.isEmpty()) {
            return BigDecimal.ZERO;
        }

        return new BigDecimal(normalized);
    }
}
