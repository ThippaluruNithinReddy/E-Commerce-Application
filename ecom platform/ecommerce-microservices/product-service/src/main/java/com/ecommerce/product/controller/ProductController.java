package com.ecommerce.product.controller;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.ecommerce.common.response.ApiResponse;
import com.ecommerce.product.dto.reponse.PagedResponse;
import com.ecommerce.product.dto.reponse.ProductDetailResponse;
import com.ecommerce.product.dto.reponse.ProductImageResponse;
import com.ecommerce.product.dto.reponse.ProductRatingResponse;
import com.ecommerce.product.dto.reponse.ProductSummaryResponse;
import com.ecommerce.product.dto.request.ProductSearchRequest;
import com.ecommerce.product.service.ProductService;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.Positive;

@RestController
@RequestMapping("/api/v1/products")
@Validated
@Tag(name = "Products", description = "Product management APIs")
@PreAuthorize("hasRole('USER') or hasRole('ADMIN')")
public class ProductController {
    
    @Autowired
    private ProductService productService;
    
    @GetMapping
    @Operation(summary = "Search products", description = "Search and filter products with pagination")
    public ResponseEntity<ApiResponse<PagedResponse<ProductSummaryResponse>>> searchProducts(
            @Valid @ModelAttribute ProductSearchRequest request) {
        
        PagedResponse<ProductSummaryResponse> result = productService.searchProducts(request);
        
        // Add metadata for pagination info
        Map<String, Object> metadata = new HashMap<>();
        metadata.put("totalElements", result.getTotalElements());
        metadata.put("totalPages", result.getTotalPages());
        metadata.put("currentPage", result.getPage());
        metadata.put("pageSize", result.getSize());
        metadata.put("hasNext", result.isHasNext());
        metadata.put("hasPrevious", result.isHasPrevious());
        
        ApiResponse<PagedResponse<ProductSummaryResponse>> response = 
            ApiResponse.success("Products retrieved successfully", result);
        response.setMetadata(metadata);
        
        return ResponseEntity.ok(response);
    }
    
    @GetMapping("/{id}")
    @Operation(summary = "Get product by ID", description = "Retrieve detailed product information by ID")
    public ResponseEntity<ApiResponse<ProductDetailResponse>> getProductById(
            @Parameter(description = "Product ID") 
            @PathVariable @Positive(message = "Product ID must be positive") Long id) {
        
        ProductDetailResponse product = productService.getProductById(id);
        
        ApiResponse<ProductDetailResponse> response = 
            ApiResponse.success("Product retrieved successfully", product);
        
        return ResponseEntity.ok(response);
    }
    
    @GetMapping("/slug/{slug}")
    @Operation(summary = "Get product by slug", description = "Retrieve detailed product information by slug")
    public ResponseEntity<ApiResponse<ProductDetailResponse>> getProductBySlug(
            @Parameter(description = "Product slug") 
            @PathVariable String slug) {
        
        ProductDetailResponse product = productService.getProductBySlug(slug);
        
        ApiResponse<ProductDetailResponse> response = 
            ApiResponse.success("Product retrieved successfully", product);
        
        return ResponseEntity.ok(response);
    }
    
    @GetMapping("/{id}/images")
    @Operation(summary = "Get product images", description = "Retrieve all images for a specific product")
    public ResponseEntity<ApiResponse<List<ProductImageResponse>>> getProductImages(
            @Parameter(description = "Product ID") 
            @PathVariable @Positive(message = "Product ID must be positive") Long id) {
        
        List<ProductImageResponse> images = productService.getProductImages(id);
        
        Map<String, Object> metadata = new HashMap<>();
        metadata.put("imageCount", images.size());
        
        ApiResponse<List<ProductImageResponse>> response = 
            ApiResponse.success("Product images retrieved successfully", images);
        response.setMetadata(metadata);
        
        return ResponseEntity.ok(response);
    }
    
    @GetMapping("/{id}/ratings")
    @Operation(summary = "Get product ratings", description = "Retrieve ratings and reviews for a specific product")
    public ResponseEntity<ApiResponse<PagedResponse<ProductRatingResponse>>> getProductRatings(
            @Parameter(description = "Product ID") 
            @PathVariable @Positive(message = "Product ID must be positive") Long id,
            
            @Parameter(description = "Page number (0-based)")
            @RequestParam(defaultValue = "0") @Min(value = 0, message = "Page number cannot be negative") int page,
            
            @Parameter(description = "Page size")
            @RequestParam(defaultValue = "20") @Min(value = 1, message = "Page size must be at least 1") 
            @Max(value = 100, message = "Page size cannot exceed 100") int size) {
        
        PagedResponse<ProductRatingResponse> ratings = productService.getProductRatings(id, page, size);
        
        Map<String, Object> metadata = new HashMap<>();
        metadata.put("totalRatings", ratings.getTotalElements());
        metadata.put("totalPages", ratings.getTotalPages());
        metadata.put("currentPage", ratings.getPage());
        metadata.put("pageSize", ratings.getSize());
        
        ApiResponse<PagedResponse<ProductRatingResponse>> response = 
            ApiResponse.success("Product ratings retrieved successfully", ratings);
        response.setMetadata(metadata);
        
        return ResponseEntity.ok(response);
    }
}