package com.shop.controller;

import com.shop.service.CategoryService;
import com.shop.service.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class DashboardController {

    @Autowired
    private ProductService productService;

    @Autowired
    private CategoryService categoryService;

    @GetMapping({"/", "/dashboard"})
    public String dashboard(Model model) {
        model.addAttribute("totalProducts",    productService.countProducts());
        model.addAttribute("totalCategories",  categoryService.countCategories());
        model.addAttribute("inventoryValue",   productService.totalInventoryValue());
        model.addAttribute("recentProducts",   productService.getAllProducts());
        return "dashboard";
    }
}
