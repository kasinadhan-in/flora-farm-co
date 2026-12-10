
package com.florafarm.controller;

import java.math.BigDecimal;
import java.util.List;

import jakarta.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.florafarm.entity.Cart;
import com.florafarm.entity.CartItem;
import com.florafarm.entity.Order;
import com.florafarm.repository.CartItemRepository;
import com.florafarm.repository.CartRepository;
import com.florafarm.service.OrderService;

@Controller
@RequestMapping("/checkout")
public class CheckoutController {

    private final CartRepository cartRepository;
    private final CartItemRepository cartItemRepository;
    private final OrderService orderService;

    public CheckoutController(
            CartRepository cartRepository,
            CartItemRepository cartItemRepository,
            OrderService orderService) {

        this.cartRepository = cartRepository;
        this.cartItemRepository = cartItemRepository;
        this.orderService = orderService;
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
    public String checkout(HttpSession session, Model model,
                           RedirectAttributes redirectAttributes) {

        Integer customerId = getCustomerId(session);

        if (customerId == null) {
            return "redirect:/login";
        }

        Cart cart = cartRepository.findByCustomerId(customerId).orElse(null);

        if (cart == null) {
            redirectAttributes.addFlashAttribute(
                    "errorMessage", "Your cart is empty.");
            return "redirect:/cart";
        }

        List<CartItem> items =
                cartItemRepository.findByCartId(cart.getCartId());

        if (items.isEmpty()) {
            redirectAttributes.addFlashAttribute(
                    "errorMessage", "Your cart is empty.");
            return "redirect:/cart";
        }

        BigDecimal total = BigDecimal.ZERO;

        for (CartItem item : items) {
            if (item.getProduct() != null) {
                BigDecimal subtotal = item.getProduct().getPrice()
                        .multiply(BigDecimal.valueOf(item.getQuantity()));

                total = total.add(subtotal);
            }
        }

        model.addAttribute("cartItems", items);
        model.addAttribute("total", total);
        model.addAttribute("order", new Order());

        return "checkout";
    }

    @PostMapping("/place")
    public String placeOrder(
            @ModelAttribute("order") Order order,
            HttpSession session,
            Model model,
            RedirectAttributes redirectAttributes) {

        Integer customerId = getCustomerId(session);

        if (customerId == null) {
            return "redirect:/login";
        }

        // Basic delivery detail validation
        if (isBlank(order.getShippingName())
                || isBlank(order.getShippingAddress())
                || isBlank(order.getCity())
                || isBlank(order.getState())
                || isBlank(order.getPostalCode())
                || isBlank(order.getPhone())) {

            redirectAttributes.addFlashAttribute(
                    "errorMessage", "Please fill in all delivery details.");

            return "redirect:/checkout";
        }

        if (!order.getPostalCode().matches("\\d{6}")) {
            redirectAttributes.addFlashAttribute(
                    "errorMessage", "Enter a valid 6-digit PIN code.");

            return "redirect:/checkout";
        }

        if (!order.getPhone().matches("\\d{10,15}")) {
            redirectAttributes.addFlashAttribute(
                    "errorMessage", "Enter a valid phone number.");

            return "redirect:/checkout";
        }

        try {
            Order savedOrder =
                    orderService.placeOrder(customerId, order);

            model.addAttribute("order", savedOrder);

            return "order-confirmation";

        } catch (IllegalStateException e) {

            redirectAttributes.addFlashAttribute(
                    "errorMessage", e.getMessage());

            return "redirect:/cart";
        }
    }

    private boolean isBlank(String value) {
        return value == null || value.trim().isEmpty();
    }
}
