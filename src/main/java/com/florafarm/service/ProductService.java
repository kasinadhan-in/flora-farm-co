
package com.florafarm.service;

import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.florafarm.entity.Product;
import com.florafarm.repository.ProductRepository;

@Service
public class ProductService {

    private final ProductRepository productRepository;

    public ProductService(ProductRepository productRepository) {
        this.productRepository = productRepository;
    }

    public List<Product> getActiveProducts() {
        return productRepository.findByStatus("ACTIVE");
    }

    public List<Product> getFarmerProducts(Integer farmerId) {
        return productRepository.findByFarmerId(farmerId);
    }

    public long countFarmerProducts(Integer farmerId) {
        return productRepository.countByFarmerId(farmerId);
    }

    public Optional<Product> getProduct(Integer id) {
        return productRepository.findById(id);
    }

    public void saveProduct(Product product) {
        productRepository.save(product);
    }

    public void deleteProduct(Integer id) {
        productRepository.deleteById(id);
    }
}
