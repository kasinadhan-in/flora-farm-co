
package com.florafarm.repository;

import org.springframework.data.jpa.repository.EntityGraph;
import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.florafarm.entity.CartItem;

@Repository
public interface CartItemRepository
        extends JpaRepository<CartItem, Integer> {

	@EntityGraph(attributePaths = "product")
	List<CartItem> findByCartId(Integer cartId);

    Optional<CartItem> findByCartIdAndProductId(
            Integer cartId, Integer productId);

    void deleteByCartIdAndProductId(
            Integer cartId, Integer productId);
}
