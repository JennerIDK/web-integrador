package com.example.demo.repository;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import javax.sql.DataSource;
import org.springframework.stereotype.Repository;
import com.example.demo.model.Producto;

@Repository
public class ProductoRepository {

    private final DataSource dataSource;
    
    public ProductoRepository(DataSource dataSource) {
        this.dataSource = dataSource;
    }

    public List<Producto> listProduct() {
        final String query = "SELECT * FROM productos";
        List<Producto> listProduct=new ArrayList<>();
        
        try (Connection conn = dataSource.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {


            while (rs.next()) {
                Producto producto=new Producto();
                producto.setIdProducto(rs.getString("id_producto"));
                producto.setNombre(rs.getString("nombre"));
                producto.setPrecio(rs.getDouble("precio"));
                producto.setStock(rs.getInt("stock"));
                producto.setEstado(rs.getString("estado"));
                listProduct.add(producto);
               
            }

            
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return listProduct;
    }
    public Producto buscarProducto(String idProducto) {
        final String query = "SELECT * FROM productos WHERE id_producto = '" + idProducto + "'";
        Producto producto=new Producto();

        try (Connection conn = dataSource.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {

            if (rs.next()) {               
                producto.setIdProducto(rs.getString("id_producto"));
                producto.setNombre(rs.getString("nombre"));
                producto.setPrecio(rs.getDouble("precio"));
                producto.setStock(rs.getInt("stock"));
                producto.setEstado(rs.getString("estado"));
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return producto;
    }

}
