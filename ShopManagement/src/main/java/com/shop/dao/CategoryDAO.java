package com.shop.dao;

import com.shop.model.Category;
import java.util.List;

public interface CategoryDAO {
    List<Category> getAllCategories();
    Category getCategoryById(Long id);
    void saveCategory(Category category);
    void updateCategory(Category category);
    void deleteCategory(Long id);
    long countCategories();
}
