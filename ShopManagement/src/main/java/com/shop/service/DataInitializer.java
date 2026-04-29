package com.shop.service;

import com.shop.model.Category;
import com.shop.model.Product;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;
import javax.annotation.PostConstruct;

@Component
public class DataInitializer {

    @Autowired
    private CategoryService categoryService;

    @Autowired
    private ProductService productService;

    @PostConstruct
    @Transactional
    public void init() {
        if (categoryService.countCategories() == 0) {
            Category electronics = new Category("Electronics", "Electronic gadgets and devices");
            Category clothing   = new Category("Clothing", "Apparel and fashion items");
            Category food       = new Category("Food & Grocery", "Everyday food items");

            categoryService.saveCategory(electronics);
            categoryService.saveCategory(clothing);
            categoryService.saveCategory(food);

            productService.saveProduct(createProduct("Smartphone X", "Latest Android phone", 24999.0, 15, electronics));
            productService.saveProduct(createProduct("Wireless Earbuds", "Noise cancelling earbuds", 3499.0, 30, electronics));
            productService.saveProduct(createProduct("Laptop Pro", "15-inch professional laptop", 65000.0, 8, electronics));
            productService.saveProduct(createProduct("Cotton T-Shirt", "Comfortable cotton tee", 499.0, 100, clothing));
            productService.saveProduct(createProduct("Denim Jeans", "Classic blue denim", 1299.0, 60, clothing));
            productService.saveProduct(createProduct("Basmati Rice 5kg", "Premium quality rice", 450.0, 200, food));
        }
    }

    private Product createProduct(String name, String desc, double price, int qty, Category cat) {
        Product p = new Product();
        p.setName(name);
        p.setDescription(desc);
        p.setPrice(price);
        p.setQuantity(qty);
        p.setCategory(cat);
        return p;
    }
}
