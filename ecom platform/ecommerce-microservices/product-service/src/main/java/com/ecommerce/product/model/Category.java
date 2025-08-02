package com.ecommerce.product.model;

import com.ecommerce.common.model.BaseEntity;
import jakarta.persistence.*;
import java.util.List;

@Entity
@Table(name = "categories")
public class Category extends BaseEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, length = 100, unique = true)
    private String name;

    @Column(nullable = false, length = 255, unique = true)
    private String slug;

    @Column(columnDefinition = "TEXT")
    private String description;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "parent_id")
    private Category parent;

    @Column(name = "sort_order", nullable = false)
    private Integer sortOrder = 0;

    @Column(name = "is_active", nullable = false)
    private Boolean isActive = true;

    // ============================================================================
    // RELATIONSHIP MAPPINGS
    // ============================================================================

    /**
     * One category can have multiple subcategories
     */
    @OneToMany(mappedBy = "parent", fetch = FetchType.LAZY)
    @OrderBy("sortOrder ASC")
    private List<Category> children;

    /**
     * One category can have multiple products
     */
    @OneToMany(mappedBy = "category", fetch = FetchType.LAZY)
    private List<Product> products;

    // ============================================================================
    // CONSTRUCTORS
    // ============================================================================

    public Category() {
        super();
    }

    public Category(String name, String slug, String description, Category parent, 
                   Integer sortOrder, Boolean isActive) {
        super();
        this.name = name;
        this.slug = slug;
        this.description = description;
        this.parent = parent;
        this.sortOrder = sortOrder;
        this.isActive = isActive;
    }

    // ============================================================================
    // GETTERS AND SETTERS
    // ============================================================================

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getSlug() {
        return slug;
    }

    public void setSlug(String slug) {
        this.slug = slug;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public Category getParent() {
        return parent;
    }

    public void setParent(Category parent) {
        this.parent = parent;
    }

    public Integer getSortOrder() {
        return sortOrder;
    }

    public void setSortOrder(Integer sortOrder) {
        this.sortOrder = sortOrder;
    }

    public Boolean getIsActive() {
        return isActive;
    }

    public void setIsActive(Boolean isActive) {
        this.isActive = isActive;
    }

    public List<Category> getChildren() {
        return children;
    }

    public void setChildren(List<Category> children) {
        this.children = children;
    }

    public List<Product> getProducts() {
        return products;
    }

    public void setProducts(List<Product> products) {
        this.products = products;
    }

    // ============================================================================
    // HELPER METHODS FOR MAPPER COMPATIBILITY
    // ============================================================================

    /**
     * Helper method for mapper to get parent ID
     * This allows the mapper to work without fetching the parent entity
     */
    public Long getParentId() {
        return parent != null ? parent.getId() : null;
    }

    // ============================================================================
    // BUSINESS METHODS
    // ============================================================================

    /**
     * Check if this category is a root category (no parent)
     */
    public boolean isRootCategory() {
        return parent == null;
    }

    /**
     * Check if this category has children
     */
    public boolean hasChildren() {
        return children != null && !children.isEmpty();
    }

    /**
     * Get the depth level of this category (0 for root, 1 for level 1, etc.)
     */
    public int getDepthLevel() {
        if (parent == null) {
            return 0;
        }
        return parent.getDepthLevel() + 1;
    }
}