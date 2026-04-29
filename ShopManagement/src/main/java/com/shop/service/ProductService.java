package com.shop.service;

import com.shop.dao.ProductDAO;
import com.shop.model.Product;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;

@Service
@Transactional
public class ProductService {

    @Autowired
    private ProductDAO productDAO;

    public List<Product> getAllProducts() { return productDAO.getAllProducts(); }

    public Product getProductById(Long id) { return productDAO.getProductById(id); }

    public void saveProduct(Product product) { productDAO.saveProduct(product); }

    public void updateProduct(Product product) { productDAO.updateProduct(product); }

    public void deleteProduct(Long id) { productDAO.deleteProduct(id); }

    public long countProducts() { return productDAO.countProducts(); }

    public double totalInventoryValue() { return productDAO.totalInventoryValue(); }
}
