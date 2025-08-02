package com.ecommerce.product.mapper;

import java.math.BigDecimal;
import java.util.Collections;
import java.util.List;
import java.util.stream.Collectors;

import org.springframework.stereotype.Component;

import com.ecommerce.product.dto.reponse.ProductDetailResponse;
import com.ecommerce.product.dto.reponse.ProductImageResponse;
import com.ecommerce.product.dto.reponse.ProductRatingResponse;
import com.ecommerce.product.dto.reponse.ProductSummaryResponse;
import com.ecommerce.product.enums.DiscountType;
import com.ecommerce.product.model.Discount;
import com.ecommerce.product.model.Product;
import com.ecommerce.product.model.ProductImage;
import com.ecommerce.product.model.ProductRating;
import com.ecommerce.product.model.ProductTag;
import com.ecommerce.product.model.Tag;

@Component
public class ProductMapper {
    
    public ProductSummaryResponse toSummaryResponse(Product product) {
        ProductSummaryResponse response = new ProductSummaryResponse();
        response.setId(product.getId());
        response.setName(product.getName());
        response.setSlug(product.getSlug());
        response.setSku(product.getSku());
        response.setPrice(product.getPrice());
        response.setDiscountedPrice(calculateDiscountedPrice(product));
        response.setStock(product.getStock());
        response.setBrand(product.getBrand());
        response.setAverageRating(product.getAverageRating());
        response.setTotalRatings(product.getTotalRatings());
        response.setCreatedAt(product.getCreatedAt());
        response.setActive(product.getIsActive()); // Fixed: getIsActive() instead of isActive()
        
        // Category info
        if (product.getCategory() != null) {
            response.setCategoryName(product.getCategory().getName());
            response.setCategorySlug(product.getCategory().getSlug());
        }
        
        // Primary image
        if (product.getImages() != null && !product.getImages().isEmpty()) {
            product.getImages().stream()
                .filter(img -> img.getIsPrimary()) // Fixed: getIsPrimary() instead of isPrimary()
                .findFirst()
                .ifPresentOrElse(
                    img -> response.setPrimaryImageUrl(img.getImageUrl()),
                    () -> response.setPrimaryImageUrl(product.getImages().get(0).getImageUrl())
                );
        }
        
        // Tags - Fixed: Extract tags from ProductTag relationship
        if (product.getProductTags() != null && !product.getProductTags().isEmpty()) {
            List<String> tagNames = product.getProductTags().stream()
                .map(ProductTag::getTag)
                .map(Tag::getName)
                .collect(Collectors.toList());
            response.setTags(tagNames);
        } else {
            response.setTags(Collections.emptyList());
        }
        
        return response;
    }
    
    public ProductDetailResponse toDetailResponse(Product product) {
        ProductDetailResponse response = new ProductDetailResponse();
        response.setId(product.getId());
        response.setName(product.getName());
        response.setDescription(product.getDescription());
        response.setSlug(product.getSlug());
        response.setSku(product.getSku());
        response.setPrice(product.getPrice());
        response.setDiscountedPrice(calculateDiscountedPrice(product));
        response.setStock(product.getStock());
        response.setBrand(product.getBrand());
        response.setWeight(product.getWeight());
        response.setDimensions(product.getDimensions());
        response.setAverageRating(product.getAverageRating());
        response.setTotalRatings(product.getTotalRatings());
        response.setActive(product.getIsActive()); // Fixed: getIsActive() instead of isActive()
        response.setCreatedAt(product.getCreatedAt());
        response.setUpdatedAt(product.getUpdatedAt());
        
        // Category
        if (product.getCategory() != null) {
            ProductDetailResponse.CategoryResponse categoryResponse = new ProductDetailResponse.CategoryResponse();
            categoryResponse.setId(product.getCategory().getId());
            categoryResponse.setName(product.getCategory().getName());
            categoryResponse.setSlug(product.getCategory().getSlug());
            categoryResponse.setDescription(product.getCategory().getDescription());
            response.setCategory(categoryResponse);
        }
        
        // Discount
        if (product.getDiscount() != null) {
            ProductDetailResponse.DiscountResponse discountResponse = new ProductDetailResponse.DiscountResponse();
            discountResponse.setId(product.getDiscount().getId());
            discountResponse.setName(product.getDiscount().getName());
            discountResponse.setType(product.getDiscount().getType().name());
            discountResponse.setValue(product.getDiscount().getValue());
            discountResponse.setStartDate(product.getDiscount().getStartDate());
            discountResponse.setEndDate(product.getDiscount().getEndDate());
            response.setDiscount(discountResponse);
        }
        
        // Images
        if (product.getImages() != null) {
            response.setImages(product.getImages().stream()
                .map(this::toImageResponse)
                .collect(Collectors.toList()));
        } else {
            response.setImages(Collections.emptyList());
        }
        
        // Tags - Fixed: Extract tags from ProductTag relationship
        if (product.getProductTags() != null && !product.getProductTags().isEmpty()) {
            List<String> tagNames = product.getProductTags().stream()
                .map(ProductTag::getTag)
                .map(Tag::getName)
                .collect(Collectors.toList());
            response.setTags(tagNames);
        } else {
            response.setTags(Collections.emptyList());
        }
        
        return response;
    }
    
    public ProductImageResponse toImageResponse(ProductImage image) {
        ProductImageResponse response = new ProductImageResponse();
        response.setId(image.getId());
        response.setImageUrl(image.getImageUrl());
        response.setAltText(image.getAltText());
        response.setPrimary(image.getIsPrimary()); // Fixed: getIsPrimary() instead of isPrimary()
        response.setSortOrder(image.getSortOrder());
        return response;
    }
    
    public ProductRatingResponse toRatingResponse(ProductRating rating) {
        ProductRatingResponse response = new ProductRatingResponse();
        response.setId(rating.getId());
        response.setUserId(rating.getUserId());
        response.setRating(rating.getRating());
        response.setComment(rating.getComment());
        response.setVerified(rating.getIsVerified()); // Assuming it's getIsVerified() based on your pattern
        response.setCreatedAt(rating.getCreatedAt());
        response.setUpdatedAt(rating.getUpdatedAt());
        return response;
    }
    
    private BigDecimal calculateDiscountedPrice(Product product) {
        if (product.getDiscount() == null || !isDiscountActive(product.getDiscount())) {
            return product.getPrice();
        }
        
        Discount discount = product.getDiscount();
        if (discount.getType() == DiscountType.PERCENT) {
            BigDecimal discountAmount = product.getPrice()
                .multiply(discount.getValue())
                .divide(BigDecimal.valueOf(100));
            return product.getPrice().subtract(discountAmount);
        } else if (discount.getType() == DiscountType.AMOUNT) {
            BigDecimal discountedPrice = product.getPrice().subtract(discount.getValue());
            // Ensure price doesn't go below zero
            return discountedPrice.compareTo(BigDecimal.ZERO) < 0 ? BigDecimal.ZERO : discountedPrice;
        }
        
        return product.getPrice();
    }
    
    private boolean isDiscountActive(Discount discount) {
        if (discount.getIsActive() == null || !discount.getIsActive()) { // Fixed: getIsActive() instead of isActive()
            return false;
        }
        
        java.time.LocalDateTime now = java.time.LocalDateTime.now();
        return !now.isBefore(discount.getStartDate()) && !now.isAfter(discount.getEndDate());
    }
}