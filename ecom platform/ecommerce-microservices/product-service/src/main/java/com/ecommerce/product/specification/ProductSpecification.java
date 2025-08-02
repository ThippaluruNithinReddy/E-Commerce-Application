package com.ecommerce.product.specification;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

import org.springframework.data.jpa.domain.Specification;
import org.springframework.util.StringUtils;

import com.ecommerce.product.dto.request.ProductSearchRequest;
import com.ecommerce.product.model.Product;

import jakarta.persistence.criteria.Join;
import jakarta.persistence.criteria.Predicate;

public class ProductSpecification {
    
    public static Specification<Product> build(ProductSearchRequest request) {
        return (root, query, criteriaBuilder) -> {
            List<Predicate> predicates = new ArrayList<>();
            
            // Always filter by active products
            predicates.add(criteriaBuilder.isTrue(root.get("isActive")));
            
            // Search by name or description
            if (StringUtils.hasText(request.getSearch())) {
                String searchTerm = "%" + request.getSearch().toLowerCase() + "%";
                Predicate namePredicate = criteriaBuilder.like(
                    criteriaBuilder.lower(root.get("name")), searchTerm);
                Predicate descriptionPredicate = criteriaBuilder.like(
                    criteriaBuilder.lower(root.get("description")), searchTerm);
                predicates.add(criteriaBuilder.or(namePredicate, descriptionPredicate));
            }
            
            // Filter by category slug
            if (StringUtils.hasText(request.getCategory())) {
                Join<Object, Object> categoryJoin = root.join("category");
                predicates.add(criteriaBuilder.equal(categoryJoin.get("slug"), request.getCategory()));
            }
            
            // Filter by brand
            if (StringUtils.hasText(request.getBrand())) {
                predicates.add(criteriaBuilder.equal(root.get("brand"), request.getBrand()));
            }
            
            // Filter by price range
            if (request.getMinPrice() != null) {
                predicates.add(criteriaBuilder.greaterThanOrEqualTo(root.get("price"), request.getMinPrice()));
            }
            if (request.getMaxPrice() != null) {
                predicates.add(criteriaBuilder.lessThanOrEqualTo(root.get("price"), request.getMaxPrice()));
            }
            
            // Filter by tags
            if (StringUtils.hasText(request.getTags())) {
                String[] tagSlugs = request.getTags().split(",");
                if (tagSlugs.length > 0) {
                    Join<Object, Object> tagJoin = root.join("tags");
                    predicates.add(tagJoin.get("slug").in(Arrays.asList(tagSlugs)));
                }
            }
            
            return criteriaBuilder.and(predicates.toArray(new Predicate[0]));
        };
    }
}