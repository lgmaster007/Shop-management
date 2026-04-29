package com.shop.dao;

import com.shop.model.Product;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public class ProductDAOImpl implements ProductDAO {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public List<Product> getAllProducts() {
        return sessionFactory.getCurrentSession()
                .createQuery("FROM Product", Product.class).list();
    }

    @Override
    public Product getProductById(Long id) {
        return sessionFactory.getCurrentSession().get(Product.class, id);
    }

    @Override
    public void saveProduct(Product product) {
        sessionFactory.getCurrentSession().save(product);
    }

    @Override
    public void updateProduct(Product product) {
        sessionFactory.getCurrentSession().update(product);
    }

    @Override
    public void deleteProduct(Long id) {
        Product p = getProductById(id);
        if (p != null) sessionFactory.getCurrentSession().delete(p);
    }

    @Override
    public long countProducts() {
        return (long) sessionFactory.getCurrentSession()
                .createQuery("SELECT COUNT(p) FROM Product p").uniqueResult();
    }

    @Override
    public double totalInventoryValue() {
        Object result = sessionFactory.getCurrentSession()
                .createQuery("SELECT SUM(p.price * p.quantity) FROM Product p").uniqueResult();
        return result != null ? (double) result : 0.0;
    }
}
