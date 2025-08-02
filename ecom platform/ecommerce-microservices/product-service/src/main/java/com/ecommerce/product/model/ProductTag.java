package com.ecommerce.product.model;

import jakarta.persistence.*;
import java.io.Serializable;
import java.util.Objects;

@Entity
@Table(name = "product_tags")
public class ProductTag {

    @EmbeddedId
    private ProductTagId id;

    @ManyToOne(fetch = FetchType.LAZY)
    @MapsId("productId")
    @JoinColumn(name = "product_id")
    private Product product;

    @ManyToOne(fetch = FetchType.LAZY)
    @MapsId("tagId")
    @JoinColumn(name = "tag_id")
    private Tag tag;

    // ============================================================================
    // CONSTRUCTORS
    // ============================================================================

    public ProductTag() {}

    public ProductTag(Product product, Tag tag) {
        this.product = product;
        this.tag = tag;
        this.id = new ProductTagId(product.getId(), tag.getId());
    }

    // ============================================================================
    // GETTERS AND SETTERS
    // ============================================================================

    public ProductTagId getId() {
        return id;
    }

    public void setId(ProductTagId id) {
        this.id = id;
    }

    public Product getProduct() {
        return product;
    }

    public void setProduct(Product product) {
        this.product = product;
    }

    public Tag getTag() {
        return tag;
    }

    public void setTag(Tag tag) {
        this.tag = tag;
    }

    // ============================================================================
    // EQUALS AND HASHCODE
    // ============================================================================

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof ProductTag)) return false;
        ProductTag that = (ProductTag) o;
        return Objects.equals(id, that.id);
    }

    @Override
    public int hashCode() {
        return Objects.hash(id);
    }
}