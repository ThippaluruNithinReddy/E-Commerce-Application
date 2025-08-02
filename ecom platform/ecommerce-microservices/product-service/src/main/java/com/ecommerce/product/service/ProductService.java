package com.ecommerce.product.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.ecommerce.product.dto.reponse.PagedResponse;
import com.ecommerce.product.dto.reponse.ProductDetailResponse;
import com.ecommerce.product.dto.reponse.ProductImageResponse;
import com.ecommerce.product.dto.reponse.ProductRatingResponse;
import com.ecommerce.product.dto.reponse.ProductSummaryResponse;
import com.ecommerce.product.dto.request.ProductSearchRequest;
import com.ecommerce.product.exception.ProductNotFoundException;
import com.ecommerce.product.mapper.ProductMapper;
import com.ecommerce.product.model.Product;
import com.ecommerce.product.model.ProductImage;
import com.ecommerce.product.model.ProductRating;
import com.ecommerce.product.repository.ProductImageRepository;
import com.ecommerce.product.repository.ProductRatingRepository;
import com.ecommerce.product.repository.ProductRepository;
import com.ecommerce.product.specification.ProductSpecification;

@Service
@Transactional(readOnly = true)
public class ProductService {
    
    @Autowired
    private ProductRepository productRepository;
    
    @Autowired
    private ProductImageRepository productImageRepository;
    
    @Autowired
    private ProductRatingRepository productRatingRepository;
    
    @Autowired
    private ProductMapper productMapper;
    
    public PagedResponse<ProductSummaryResponse> searchProducts(ProductSearchRequest request) {
        Specification<Product> spec = ProductSpecification.build(request);
        
        Sort sort = createSort(request.getSort());
        Pageable pageable = PageRequest.of(request.getPage(), request.getSize(), sort);
        
        Page<Product> productPage = productRepository.findAll(spec, pageable);
        
        List<ProductSummaryResponse> content = productPage.getContent()
            .stream()
            .map(productMapper::toSummaryResponse)
            .toList();
        
        return new PagedResponse<>(
            content,
            productPage.getNumber(),
            productPage.getSize(),
            productPage.getTotalElements(),
            productPage.getTotalPages()
        );
    }
    
    public ProductDetailResponse getProductById(Long id) {
        Product product = productRepository.findByIdWithDetails(id)
            .orElseThrow(() -> new ProductNotFoundException("Product not found with id: " + id));
        
        return productMapper.toDetailResponse(product);
    }
    
    public ProductDetailResponse getProductBySlug(String slug) {
        Product product = productRepository.findBySlugWithDetails(slug)
            .orElseThrow(() -> new ProductNotFoundException("Product not found with slug: " + slug));
        
        return productMapper.toDetailResponse(product);
    }
    
    public List<ProductImageResponse> getProductImages(Long productId) {
        // Verify product exists
        if (!productRepository.existsById(productId)) {
            throw new ProductNotFoundException("Product not found with id: " + productId);
        }
        
        List<ProductImage> images = productImageRepository.findByProductIdOrderBySortOrderAsc(productId);
        return images.stream()
            .map(productMapper::toImageResponse)
            .toList();
    }
    
    public PagedResponse<ProductRatingResponse> getProductRatings(Long productId, int page, int size) {
        // Verify product exists
        if (!productRepository.existsById(productId)) {
            throw new ProductNotFoundException("Product not found with id: " + productId);
        }
        
        Pageable pageable = PageRequest.of(page, size);
        Page<ProductRating> ratingsPage = productRatingRepository
            .findByProductIdOrderByCreatedAtDesc(productId, pageable);
        
        List<ProductRatingResponse> content = ratingsPage.getContent()
            .stream()
            .map(productMapper::toRatingResponse)
            .toList();
        
        return new PagedResponse<>(
            content,
            ratingsPage.getNumber(),
            ratingsPage.getSize(),
            ratingsPage.getTotalElements(),
            ratingsPage.getTotalPages()
        );
    }
    
    private Sort createSort(String sortParam) {
        String[] sortParts = sortParam.split(",");
        String field = sortParts[0];
        String direction = sortParts.length > 1 ? sortParts[1] : "asc";
        
        Sort.Direction sortDirection = "desc".equalsIgnoreCase(direction) 
            ? Sort.Direction.DESC 
            : Sort.Direction.ASC;
        
        return Sort.by(sortDirection, field);
    }
}