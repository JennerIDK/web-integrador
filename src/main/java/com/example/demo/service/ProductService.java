package com.example.demo.service;

import java.util.List;

import com.example.demo.model.Producto;

public interface ProductService {

    public List<Producto> listProduct();
    public Producto buscarProducto(String idProducto);
    
}
