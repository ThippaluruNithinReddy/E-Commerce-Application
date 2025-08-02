package com.ecommerce.product.repository;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.ecommerce.product.model.Product;

@Repository
public interface ProductRepository extends JpaRepository<Product, Long>, JpaSpecificationExecutor<Product> {
    
    Optional<Product> findByIdAndIsActiveTrue(Long id);
    
    Optional<Product> findBySlugAndIsActiveTrue(String slug);
    
    @Query("SELECT p FROM Product p " +
           "LEFT JOIN FETCH p.category " +
           "LEFT JOIN FETCH p.discount " +
           "LEFT JOIN FETCH p.images " +
           "LEFT JOIN FETCH p.tags " +
           "WHERE p.id = :id AND p.isActive = true")
    Optional<Product> findByIdWithDetails(@Param("id") Long id);
    
    @Query("SELECT p FROM Product p " +
           "LEFT JOIN FETCH p.category " +
           "LEFT JOIN FETCH p.discount " +
           "LEFT JOIN FETCH p.images " +
           "LEFT JOIN FETCH p.tags " +
           "WHERE p.slug = :slug AND p.isActive = true")
    Optional<Product> findBySlugWithDetails(@Param("slug") String slug);
    
    boolean existsBySkuAndIdNot(String sku, Long id);
    
    boolean existsBySlugAndIdNot(String slug, Long id);
}