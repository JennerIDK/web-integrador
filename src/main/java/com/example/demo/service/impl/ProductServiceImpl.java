package com.example.demo.service.impl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.demo.model.Producto;
import com.example.demo.repository.ProductoRepository;
import com.example.demo.service.ProductService;

@Service
public class ProductServiceImpl implements ProductService{

   @Autowired
    private ProductoRepository productoRepository;


    public List<Producto> listProduct(){
        return productoRepository.listProduct();
    }

    public Producto buscarProducto(String idProducto){
        return productoRepository.buscarProducto(idProducto);
    }
}
