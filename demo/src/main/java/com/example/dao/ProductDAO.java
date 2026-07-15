package com.example.dao;

import com.example.model.Product;
import com.example.util.DBConnection;

import java.sql.Connection;
import java.sql.DatabaseMetaData;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class ProductDAO {

    public List<Product> getAllProducts() {
        List<Product> list = new ArrayList<>();

        String sql = "SELECT id, name, category, material, gia_nhap, gia_ban, quantity, description FROM product ORDER BY id ASC";

        try {
            Connection conn = DBConnection.getConnection();
            prepareProductTable(conn);

            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Product p = new Product();

                p.setId(rs.getInt("id"));
                p.setName(rs.getString("name"));
                p.setCategory(rs.getString("category"));
                p.setMaterial(rs.getString("material"));
                p.setGiaNhap(rs.getBigDecimal("gia_nhap"));
                p.setGiaBan(rs.getBigDecimal("gia_ban"));
                p.setQuantity(rs.getInt("quantity"));
                p.setDescription(rs.getString("description"));

                list.add(p);
            }

            rs.close();
            ps.close();
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public void addProduct(Product p) {
        try {
            Connection conn = DBConnection.getConnection();
            prepareProductTable(conn);

            boolean hasPrice = hasColumn(conn, "price");
            String sql;

            if (hasPrice) {
                sql = "INSERT INTO product(name, category, material, gia_nhap, gia_ban, quantity, description, price) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
            } else {
                sql = "INSERT INTO product(name, category, material, gia_nhap, gia_ban, quantity, description) VALUES (?, ?, ?, ?, ?, ?, ?)";
            }

            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, p.getName());
            ps.setString(2, p.getCategory());
            ps.setString(3, p.getMaterial());
            ps.setBigDecimal(4, p.getGiaNhap());
            ps.setBigDecimal(5, p.getGiaBan());
            ps.setInt(6, p.getQuantity());
            ps.setString(7, p.getDescription());

            if (hasPrice) {
                ps.setBigDecimal(8, p.getGiaBan());
            }

            ps.executeUpdate();

            ps.close();
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void updateProduct(Product p) {
        try {
            Connection conn = DBConnection.getConnection();
            prepareProductTable(conn);

            boolean hasPrice = hasColumn(conn, "price");
            String sql;

            if (hasPrice) {
                sql = "UPDATE product SET name=?, category=?, material=?, gia_nhap=?, gia_ban=?, quantity=?, description=?, price=? WHERE id=?";
            } else {
                sql = "UPDATE product SET name=?, category=?, material=?, gia_nhap=?, gia_ban=?, quantity=?, description=? WHERE id=?";
            }

            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, p.getName());
            ps.setString(2, p.getCategory());
            ps.setString(3, p.getMaterial());
            ps.setBigDecimal(4, p.getGiaNhap());
            ps.setBigDecimal(5, p.getGiaBan());
            ps.setInt(6, p.getQuantity());
            ps.setString(7, p.getDescription());

            if (hasPrice) {
                ps.setBigDecimal(8, p.getGiaBan());
                ps.setInt(9, p.getId());
            } else {
                ps.setInt(8, p.getId());
            }

            ps.executeUpdate();

            ps.close();
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void deleteProduct(int id) {
        String sql = "DELETE FROM product WHERE id=?";

        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setInt(1, id);
            ps.executeUpdate();

            ps.close();
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private void prepareProductTable(Connection conn) throws Exception {
        if (conn == null) {
            throw new Exception("Không kết nối được database.");
        }

        boolean hasPrice = hasColumn(conn, "price");
        boolean hasGiaNhap = hasColumn(conn, "gia_nhap");
        boolean hasGiaBan = hasColumn(conn, "gia_ban");

        Statement st = conn.createStatement();

        if (!hasGiaNhap) {
            st.executeUpdate("ALTER TABLE product ADD COLUMN gia_nhap DECIMAL(10,2) NOT NULL DEFAULT 0.00 AFTER material");
        }

        if (!hasGiaBan) {
            st.executeUpdate("ALTER TABLE product ADD COLUMN gia_ban DECIMAL(10,2) NOT NULL DEFAULT 0.00 AFTER gia_nhap");
        }

        if (hasPrice) {
            st.executeUpdate("UPDATE product SET gia_ban = price WHERE gia_ban = 0 OR gia_ban IS NULL");
            st.executeUpdate("UPDATE product SET gia_nhap = price WHERE gia_nhap = 0 OR gia_nhap IS NULL");
        }

        st.close();
    }

    private boolean hasColumn(Connection conn, String columnName) throws Exception {
        DatabaseMetaData metaData = conn.getMetaData();

        ResultSet rs = metaData.getColumns(conn.getCatalog(), null, "product", columnName);
        boolean exists = rs.next();
        rs.close();

        return exists;
    }
}
