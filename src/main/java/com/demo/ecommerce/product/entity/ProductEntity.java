package com.demo.ecommerce.product.entity;

import java.time.Instant;

import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.UpdateTimestamp;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity 
@Table(name = "product")
@Setter 
@Getter 
@AllArgsConstructor 
@NoArgsConstructor 
public class ProductEntity {

    @Id 
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
    private Long id;

    @Column(name = "introduction", nullable = false)
    private String introduction;

    @Column(name = "sales_count")
    private Long salesCount;

    @Column(name = "star_display")
    private Double starDisplay;

    @Column(name = "category_id", nullable = false)
    private Long categoryId;

    @Column(name = "description_url", nullable = false)
    private String descriptionUrl;

    @Column(name = "created_at")
    private Instant createdAt;

    @Column(name = "updated_at")
    @CreationTimestamp 
    private Instant updatedAt;

    @Column(name = "deleted_at")
    @UpdateTimestamp 
    private Instant deletedAt;

}
