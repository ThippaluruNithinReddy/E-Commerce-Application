package com.ecommerce.product.repository;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.ecommerce.product.model.ProductRating;

@Repository
public interface ProductRatingRepository extends JpaRepository<ProductRating, Long> {
    
    Page<ProductRating> findByProductIdOrderByCreatedAtDesc(Long productId, Pageable pageable);
    
    boolean existsByProductIdAndUserId(Long productId, String userId);
}
