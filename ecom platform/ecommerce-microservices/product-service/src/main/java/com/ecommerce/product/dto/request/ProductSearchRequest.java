package com.ecommerce.product.dto.request;

import jakarta.validation.constraints.*;
import java.math.BigDecimal;

public class ProductSearchRequest {
    
    @Min(value = 0, message = "Page number cannot be negative")
    private Integer page = 0;
    
    @Min(value = 1, message = "Page size must be at least 1")
    @Max(value = 100, message = "Page size cannot exceed 100")
    private Integer size = 20;
    
    @Pattern(regexp = "^(name|price|createdAt|averageRating),(asc|desc)$", 
             message = "Sort must be in format: field,direction")
    private String sort = "createdAt,desc";
    
    @Size(max = 100, message = "Category slug cannot exceed 100 characters")
    private String category;
    
    @Size(max = 100, message = "Brand name cannot exceed 100 characters")
    private String brand;
    
    @DecimalMin(value = "0.01", message = "Minimum price must be positive")
    private BigDecimal minPrice;
    
    @DecimalMin(value = "0.01", message = "Maximum price must be positive")
    private BigDecimal maxPrice;
    
    @Size(min = 2, max = 100, message = "Search query must be between 2 and 100 characters")
    private String search;
    
    private String tags; // comma-separated tag slugs
    
    @AssertTrue(message = "Maximum price must be greater than minimum price")
    public boolean isPriceRangeValid() {
        return minPrice == null || maxPrice == null || maxPrice.compareTo(minPrice) >= 0;
    }
    
    // Getters and setters
    public Integer getPage() { return page; }
    public void setPage(Integer page) { this.page = page; }
    
    public Integer getSize() { return size; }
    public void setSize(Integer size) { this.size = size; }
    
    public String getSort() { return sort; }
    public void setSort(String sort) { this.sort = sort; }
    
    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }
    
    public String getBrand() { return brand; }
    public void setBrand(String brand) { this.brand = brand; }
    
    public BigDecimal getMinPrice() { return minPrice; }
    public void setMinPrice(BigDecimal minPrice) { this.minPrice = minPrice; }
    
    public BigDecimal getMaxPrice() { return maxPrice; }
    public void setMaxPrice(BigDecimal maxPrice) { this.maxPrice = maxPrice; }
    
    public String getSearch() { return search; }
    public void setSearch(String search) { this.search = search; }
    
    public String getTags() { return tags; }
    public void setTags(String tags) { this.tags = tags; }
}