
package com.florafarm.service;

import java.util.List;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.florafarm.entity.Cart;
import com.florafarm.entity.CartItem;
import com.florafarm.entity.Product;
import com.florafarm.repository.CartRepository;
import com.florafarm.repository.CartItemRepository;
import com.florafarm.repository.ProductRepository;

@Service
public class CartService {

    private final CartRepository cartRepository;
    private final CartItemRepository cartItemRepository;
    private final ProductRepository productRepository;

    public CartService(
            CartRepository cartRepository,
            CartItemRepository cartItemRepository,
            ProductRepository productRepository) {

        this.cartRepository = cartRepository;
        this.cartItemRepository = cartItemRepository;
        this.productRepository = productRepository;
    }

    private Cart getOrCreateCart(Integer customerId) {

        return cartRepository.findByCustomerId(customerId)
                .orElseGet(() -> {
                    Cart cart = new Cart();
                    cart.setCustomerId(customerId);
                    return cartRepository.save(cart);
                });
    }

    @Transactional
    public void addProduct(Integer customerId, Integer productId) {

        Cart cart = getOrCreateCart(customerId);

        Product product = productRepository.findById(productId)
                .orElseThrow(() ->
                        new IllegalArgumentException("Product not found."));

        if (!"ACTIVE".equals(product.getStatus())) {
            throw new IllegalArgumentException(
                    "This product is currently unavailable.");
        }

        if (product.getStockQuantity() < 1) {
            throw new IllegalArgumentException("Product is out of stock.");
        }

        CartItem item = cartItemRepository
                .findByCartIdAndProductId(cart.getCartId(), productId)
                .orElse(null);

        if (item != null) {

            if (item.getQuantity() >= product.getStockQuantity()) {
                throw new IllegalArgumentException(
                        "Available stock limit reached.");
            }

            item.setQuantity(item.getQuantity() + 1);

        } else {

            item = new CartItem();
            item.setCartId(cart.getCartId());
            item.setProductId(productId);
            item.setQuantity(1);
        }

        cartItemRepository.save(item);
    }

    @Transactional(readOnly = true)
    public List<CartItem> getCartItems(Integer customerId) {

        Cart cart = cartRepository.findByCustomerId(customerId)
                .orElse(null);

        if (cart == null) {
            return List.of();
        }

        return cartItemRepository.findByCartId(cart.getCartId());
    }

    @Transactional
    public void updateQuantity(
            Integer customerId, Integer cartItemId, Integer quantity) {

        if (quantity == null || quantity < 1) {
            throw new IllegalArgumentException("Invalid quantity.");
        }

        Cart cart = cartRepository.findByCustomerId(customerId)
                .orElseThrow();

        CartItem item = cartItemRepository.findById(cartItemId)
                .orElseThrow();

        if (!cart.getCartId().equals(item.getCartId())) {
            throw new IllegalArgumentException("Invalid cart item.");
        }

        Product product = productRepository.findById(item.getProductId())
                .orElseThrow();

        if (quantity > product.getStockQuantity()) {
            throw new IllegalArgumentException(
                    "Only " + product.getStockQuantity()
                    + " items are available.");
        }

        item.setQuantity(quantity);
        cartItemRepository.save(item);
    }

    @Transactional
    public void removeItem(Integer customerId, Integer cartItemId) {

        Cart cart = cartRepository.findByCustomerId(customerId)
                .orElseThrow();

        CartItem item = cartItemRepository.findById(cartItemId)
                .orElseThrow();

        if (!cart.getCartId().equals(item.getCartId())) {
            throw new IllegalArgumentException("Invalid cart item.");
        }

        cartItemRepository.delete(item);
    }
}
