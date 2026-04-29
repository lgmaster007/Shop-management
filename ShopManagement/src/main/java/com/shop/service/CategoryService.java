package com.shop.service;

import com.shop.dao.CategoryDAO;
import com.shop.model.Category;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;

@Service
@Transactional
public class CategoryService {

    @Autowired
    private CategoryDAO categoryDAO;

    public List<Category> getAllCategories() { return categoryDAO.getAllCategories(); }

    public Category getCategoryById(Long id) { return categoryDAO.getCategoryById(id); }

    public void saveCategory(Category category) { categoryDAO.saveCategory(category); }

    public void updateCategory(Category category) { categoryDAO.updateCategory(category); }

    public void deleteCategory(Long id) { categoryDAO.deleteCategory(id); }

    public long countCategories() { return categoryDAO.countCategories(); }
}
