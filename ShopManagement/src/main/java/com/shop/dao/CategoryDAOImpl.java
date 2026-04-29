package com.shop.dao;

import com.shop.model.Category;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public class CategoryDAOImpl implements CategoryDAO {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public List<Category> getAllCategories() {
        return sessionFactory.getCurrentSession()
                .createQuery("FROM Category", Category.class).list();
    }

    @Override
    public Category getCategoryById(Long id) {
        return sessionFactory.getCurrentSession().get(Category.class, id);
    }

    @Override
    public void saveCategory(Category category) {
        sessionFactory.getCurrentSession().save(category);
    }

    @Override
    public void updateCategory(Category category) {
        sessionFactory.getCurrentSession().update(category);
    }

    @Override
    public void deleteCategory(Long id) {
        Category c = getCategoryById(id);
        if (c != null) sessionFactory.getCurrentSession().delete(c);
    }

    @Override
    public long countCategories() {
        return (long) sessionFactory.getCurrentSession()
                .createQuery("SELECT COUNT(c) FROM Category c").uniqueResult();
    }
}
