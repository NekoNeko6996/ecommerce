package com.demo.ecommerce.product.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.demo.ecommerce.product.entity.ProductEntity;

public interface ProductRepository extends JpaRepository<ProductEntity, Long> {

}
