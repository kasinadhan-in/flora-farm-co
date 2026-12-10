
package com.florafarm.controller;

import java.math.BigDecimal;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.florafarm.entity.CartItem;
import com.florafarm.service.CartService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/cart")
public class CartController {

    private final CartService cartService;

    public CartController(CartService cartService) {
        this.cartService = cartService;
    }

    private Integer getCustomerId(HttpSession session) {

        Object userId = session.getAttribute("loggedInUserId");
        Object userType = session.getAttribute("loggedInUserType");

        if (userId == null || !"CUSTOMER".equals(userType)) {
            return null;
        }

        return (Integer) userId;
    }

    @GetMapping
    public String viewCart(
            HttpSession session,
            Model model,
            RedirectAttributes redirectAttributes) {

        Integer customerId = getCustomerId(session);

        if (customerId == null) {
            redirectAttributes.addFlashAttribute(
                    "error", "Please log in as a customer to view your cart.");
            return "redirect:/login";
        }

        var items = cartService.getCartItems(customerId);

        BigDecimal total = BigDecimal.ZERO;

        for (CartItem item : items) {
            total = total.add(
                    item.getProduct().getPrice()
                            .multiply(BigDecimal.valueOf(item.getQuantity())));
        }

        model.addAttribute("items", items);
        model.addAttribute("total", total);

        return "cart";
    }

    @PostMapping("/add")
    public String addToCart(
            @RequestParam Integer productId,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        Integer customerId = getCustomerId(session);

        if (customerId == null) {
            redirectAttributes.addFlashAttribute(
                    "error", "Please log in as a customer before adding products.");
            return "redirect:/login";
        }

        try {
            cartService.addProduct(customerId, productId);
            redirectAttributes.addFlashAttribute(
                    "success", "Product added to your cart.");
        } catch (IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
        }

        return "redirect:/cart";
    }

    @PostMapping("/update")
    public String updateQuantity(
            @RequestParam Integer cartItemId,
            @RequestParam Integer quantity,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        Integer customerId = getCustomerId(session);

        if (customerId == null) {
            return "redirect:/login";
        }

        try {
            cartService.updateQuantity(customerId, cartItemId, quantity);
        } catch (IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
        }

        return "redirect:/cart";
    }

    @PostMapping("/remove")
    public String removeItem(
            @RequestParam Integer cartItemId,
            HttpSession session) {

        Integer customerId = getCustomerId(session);

        if (customerId == null) {
            return "redirect:/login";
        }

        cartService.removeItem(customerId, cartItemId);

        return "redirect:/cart";
    }
}
