package com.ecommerce.product.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.ecommerce.product.model.Discount;

public interface DiscountRepository extends JpaRepository<Discount, Long> {
    List<Discount> findByIsActiveTrue();
}
