
package com.florafarm.controller;

import java.math.BigDecimal;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.florafarm.entity.Product;
import com.florafarm.service.ProductService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/farmer")
public class FarmerController {

    private final ProductService productService;

    public FarmerController(ProductService productService) {
        this.productService = productService;
    }

    private Integer getFarmerId(HttpSession session) {
        Object userId = session.getAttribute("loggedInUserId");
        Object userType = session.getAttribute("loggedInUserType");

        if (userId == null || !"FARMER".equals(userType)) {
            return null;
        }

        return (Integer) userId;
    }

    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {

        Integer farmerId = getFarmerId(session);

        if (farmerId == null) {
            return "redirect:/login";
        }

        model.addAttribute("products",
                productService.getFarmerProducts(farmerId));

        model.addAttribute("productCount",
                productService.countFarmerProducts(farmerId));

        return "farmer-dashboard";
    }

    @GetMapping("/products/add")
    public String addProductPage(HttpSession session) {

        if (getFarmerId(session) == null) {
            return "redirect:/login";
        }

        return "farmer-product-form";
    }

    @PostMapping("/products/save")
    public String saveProduct(
            @RequestParam(required = false) Integer productId,
            @RequestParam String productName,
            @RequestParam String description,
            @RequestParam BigDecimal price,
            @RequestParam Integer stockQuantity,
            @RequestParam Integer categoryId,
            @RequestParam(required = false) String imagePath,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        Integer farmerId = getFarmerId(session);

        if (farmerId == null) {
            return "redirect:/login";
        }

        if (productName.isBlank() || price.compareTo(BigDecimal.ZERO) <= 0
                || stockQuantity < 0
                || categoryId < 1 || categoryId > 5) {
            redirectAttributes.addFlashAttribute(
                    "error", "Please enter valid product details.");
            return "redirect:/farmer/products/add";
        }

        Product product;

        if (productId != null) {
            product = productService.getProduct(productId).orElse(null);

            if (product == null || !farmerId.equals(product.getFarmerId())) {
                return "redirect:/farmer/dashboard";
            }
        } else {
            product = new Product();
            product.setFarmerId(farmerId);
            product.setStatus("ACTIVE");
        }

        product.setProductName(productName.trim());
        product.setDescription(description);
        product.setPrice(price);
        product.setStockQuantity(stockQuantity);
        product.setCategoryId(categoryId);
        product.setImagePath(
                imagePath == null || imagePath.isBlank()
                        ? null : imagePath.trim());

        productService.saveProduct(product);

        redirectAttributes.addFlashAttribute(
                "success", "Product saved successfully.");

        return "redirect:/farmer/dashboard";
    }

    @GetMapping("/products/edit/{id}")
    public String editProduct(
            @PathVariable Integer id,
            HttpSession session,
            Model model) {

        Integer farmerId = getFarmerId(session);

        if (farmerId == null) {
            return "redirect:/login";
        }

        Product product = productService.getProduct(id).orElse(null);

        if (product == null || !farmerId.equals(product.getFarmerId())) {
            return "redirect:/farmer/dashboard";
        }

        model.addAttribute("product", product);
        return "farmer-product-form";
    }

    @PostMapping("/products/delete/{id}")
    public String deleteProduct(
            @PathVariable Integer id,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        Integer farmerId = getFarmerId(session);

        if (farmerId == null) {
            return "redirect:/login";
        }

        Product product = productService.getProduct(id).orElse(null);

        if (product != null && farmerId.equals(product.getFarmerId())) {
            productService.deleteProduct(id);
            redirectAttributes.addFlashAttribute(
                    "success", "Product deleted successfully.");
        }

        return "redirect:/farmer/dashboard";
    }

    @PostMapping("/products/status/{id}")
    public String changeStatus(
            @PathVariable Integer id,
            HttpSession session) {

        Integer farmerId = getFarmerId(session);

        if (farmerId == null) {
            return "redirect:/login";
        }

        Product product = productService.getProduct(id).orElse(null);

        if (product != null && farmerId.equals(product.getFarmerId())) {
            product.setStatus(
                    "ACTIVE".equals(product.getStatus())
                            ? "INACTIVE" : "ACTIVE");

            productService.saveProduct(product);
        }

        return "redirect:/farmer/dashboard";
    }
}
