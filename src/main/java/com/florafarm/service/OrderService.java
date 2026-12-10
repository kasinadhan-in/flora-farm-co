
package com.florafarm.service;

import java.math.BigDecimal;
import java.util.List;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.florafarm.entity.Cart;
import com.florafarm.entity.CartItem;
import com.florafarm.entity.Order;
import com.florafarm.entity.OrderItem;
import com.florafarm.entity.Product;
import com.florafarm.repository.CartItemRepository;
import com.florafarm.repository.CartRepository;
import com.florafarm.repository.OrderItemRepository;
import com.florafarm.repository.OrderRepository;
import com.florafarm.repository.ProductRepository;

@Service
public class OrderService {

    private final CartRepository cartRepository;
    private final CartItemRepository cartItemRepository;
    private final OrderRepository orderRepository;
    private final OrderItemRepository orderItemRepository;
    private final ProductRepository productRepository;

    public OrderService(
            CartRepository cartRepository,
            CartItemRepository cartItemRepository,
            OrderRepository orderRepository,
            OrderItemRepository orderItemRepository,
            ProductRepository productRepository) {

        this.cartRepository = cartRepository;
        this.cartItemRepository = cartItemRepository;
        this.orderRepository = orderRepository;
        this.orderItemRepository = orderItemRepository;
        this.productRepository = productRepository;
    }

    @Transactional
    public Order placeOrder(Integer customerId, Order order) {

        Cart cart = cartRepository.findByCustomerId(customerId)
                .orElseThrow(() -> new IllegalStateException("Cart not found"));

        List<CartItem> cartItems =
                cartItemRepository.findByCartId(cart.getCartId());

        if (cartItems.isEmpty()) {
            throw new IllegalStateException("Your cart is empty");
        }

        BigDecimal total = BigDecimal.ZERO;

        // Validate products and calculate total using current database prices
        for (CartItem item : cartItems) {

            Product product = item.getProduct();

            if (product == null || !"ACTIVE".equals(product.getStatus())) {
                throw new IllegalStateException(
                        "A product in your cart is no longer available");
            }

            if (item.getQuantity() == null || item.getQuantity() <= 0) {
                throw new IllegalStateException("Invalid product quantity");
            }

            if (product.getStockQuantity() < item.getQuantity()) {
                throw new IllegalStateException(
                        "Insufficient stock for " + product.getProductName());
            }

            BigDecimal subtotal = product.getPrice()
                    .multiply(BigDecimal.valueOf(item.getQuantity()));

            total = total.add(subtotal);
        }

        // Prepare and save the order
        order.setCustomerId(customerId);
        order.setTotalAmount(total);
        order.setPaymentMethod("COD");
        order.setOrderStatus("PENDING");

        Order savedOrder = orderRepository.save(order);

        // Save individual order items and update stock
        for (CartItem item : cartItems) {

            Product product = item.getProduct();

            BigDecimal subtotal = product.getPrice()
                    .multiply(BigDecimal.valueOf(item.getQuantity()));

            OrderItem orderItem = new OrderItem();

            orderItem.setOrderId(savedOrder.getOrderId());
            orderItem.setProductId(product.getProductId());
            orderItem.setQuantity(item.getQuantity());
            orderItem.setUnitPrice(product.getPrice());
            orderItem.setSubtotal(subtotal);

            orderItemRepository.save(orderItem);

            product.setStockQuantity(
                    product.getStockQuantity() - item.getQuantity());

            productRepository.save(product);
        }

        // Clear the customer's cart
        cartItemRepository.deleteAll(cartItems);

        return savedOrder;
    }
}
